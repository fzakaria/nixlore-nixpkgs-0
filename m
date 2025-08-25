From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/containers-imperative: enable containers explicitly
Date: Mon, 25 Aug 2025 19:22:42 +0000
Message-ID: <436855.patch.6077545d0493@nixpkgs.nixlore.dev>
In-Reply-To: <436855@nixpkgs.nixlore.dev>
References: <436855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436855/commits/6077545d049338011b07f73183018b67ffccc9c4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-imperative.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index 630bcbdf64be..bc0842189e12 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -19,6 +19,8 @@
     {
       imports = [ ../modules/installer/cd-dvd/channel.nix ];
 
+      boot.enableContainers = true;
+
       # XXX: Sandbox setup fails while trying to hardlink files from the host's
       #      store file system into the prepared chroot directory.
       nix.settings.sandbox = false;
