From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licenseclassifier: fix panic on send to closed channel
Date: Sun, 08 Nov 2026 12:17:34 +0000
Message-ID: <584927.patch.63795f2bbe96@nixpkgs.nixlore.dev>
In-Reply-To: <584927@nixpkgs.nixlore.dev>
References: <584927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584927/commits/63795f2bbe968843fc846533fa73e870e882006e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`identify_license` can panic with "send on closed channel". Each worker
calls `wg.Done()` and then puts its slot back into `task`. After the last
`wg.Done()`, the goroutine that waits on `wg` can close `task` before
that send. Put the slot back first.

Assisted-by: Claude:claude-opus-5-5
---
 .../fix-send-on-closed-channel.patch          | 20 +++++++++++++++++++
 pkgs/by-name/li/licenseclassifier/package.nix |  3 +++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/li/licenseclassifier/fix-send-on-closed-channel.patch

diff --git a/pkgs/by-name/li/licenseclassifier/fix-send-on-closed-channel.patch b/pkgs/by-name/li/licenseclassifier/fix-send-on-closed-channel.patch
new file mode 100644
index 000000000000..0fc5c4aae4f5
--- /dev/null
+++ b/pkgs/by-name/li/licenseclassifier/fix-send-on-closed-channel.patch
@@ -0,0 +1,20 @@
+The deferred function of `analyze` called `wg.Done()` before it put its
+slot back into `task`. After the last `wg.Done()`, the goroutine that waits
+on `wg` can close `task` before that send, which panics with "send on closed
+channel". Put the slot back first: `task` has room for it, so the send does
+not block.
+
+Upstream: https://github.com/google/licenseclassifier/pull/76
+
+--- a/tools/identify_license/backend/backend.go
++++ b/tools/identify_license/backend/backend.go
+@@ -82,8 +82,8 @@ func (b *ClassifierBackend) ClassifyLicenses(numTasks int, filenames []string, h
+ 	var wg sync.WaitGroup
+ 	analyze := func(filename string) {
+ 		defer func() {
+-			wg.Done()
+ 			task <- true
++			wg.Done()
+ 		}()
+ 		if err := b.classifyLicense(filename, headers); err != nil {
+ 			errs <- err
diff --git a/pkgs/by-name/li/licenseclassifier/package.nix b/pkgs/by-name/li/licenseclassifier/package.nix
index 3c6d7067ece5..232565b0ceba 100644
--- a/pkgs/by-name/li/licenseclassifier/package.nix
+++ b/pkgs/by-name/li/licenseclassifier/package.nix
@@ -18,6 +18,9 @@ buildGoModule (finalAttrs: {
   # The new and improved "License Classifier v2" is hidden in a subdirectory.
   sourceRoot = "${finalAttrs.src.name}/v2";
 
+  # https://github.com/google/licenseclassifier/pull/76, which also adds an API.
+  patches = [ ./fix-send-on-closed-channel.patch ];
+
   vendorHash = "sha256-u0VR8DCmbZS0MF26Y4HfqtLaGyX2n2INdAidVNbnXPE=";
 
   ldflags = [
