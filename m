From: "Robin Wohlers-Reichel" <robin@entire.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 10:18:34 +0000
Message-ID: <490989.patch.646776542ed4@nixpkgs.nixlore.dev>
In-Reply-To: <490989@nixpkgs.nixlore.dev>
References: <490989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490989/commits/646776542ed41afbbafcb515975e48c978cc18bd
X-GitHub-Login: squishykid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  5 ++++
 pkgs/by-name/en/entire/package.nix | 48 ++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/en/entire/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de197a270ddc..272538eb82ac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25234,6 +25234,11 @@
     githubId = 20484159;
     keys = [ { fingerprint = "F246 425A 7650 6F37 0552  BA8D DEA9 C405 09D9 65F5"; } ];
   };
+  squishykid = {
+    github = "squishykid";
+    githubId = 2177912;
+    name = "squishykid";
+  };
   srgom = {
     github = "SRGOM";
     githubId = 8103619;
diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
new file mode 100644
index 000000000000..2daa58950898
--- /dev/null
+++ b/pkgs/by-name/en/entire/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "entire";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "entireio";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6/TsSmJ0z72Ta5ZihO06uV4Mik+fFpm8eCa7d5zlq24=";
+  };
+
+  postPatch = ''
+    substituteInPlace go.mod --replace-fail "go 1.25.6" "go 1.25.5"
+  '';
+
+  vendorHash = "sha256-rh2VhdwNT5XJYCVjj8tnoY7cacEhc/kcxi0NHYFPYO8=";
+
+  subPackages = [ "cmd/entire" ];
+
+  nativeCheckInputs = [ git ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/entireio/cli/cmd/entire/cli/buildinfo.Version=${finalAttrs.version}"
+    "-X=github.com/entireio/cli/cmd/entire/cli/buildinfo.Commit=${finalAttrs.src.rev}"
+  ];
+
+  meta = {
+    description = "Entire is a new developer platform that hooks into your git workflow to capture AI agent sessions on every push, unifying your code with its context and reasoning";
+    homepage = "https://github.com/entireio/cli";
+    changelog = "https://github.com/entireio/cli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ squishykid ];
+    mainProgram = "entire";
+  };
+})
