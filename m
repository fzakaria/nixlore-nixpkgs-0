From: "greedoftheendless" <greedoftheendless@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added package.nix file along with me in mainters list
Date: Thu, 16 Oct 2025 17:52:57 +0000
Message-ID: <452665.patch.239f5cedfc74@nixpkgs.nixlore.dev>
In-Reply-To: <452665@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665/commits/239f5cedfc7475527c6dd3e8b3c4e370f8f927e6
X-GitHub-Login: greedoftheendless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++++
 pkgs/by-name/wi/wifitui/package.nix | 28 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/wi/wifitui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a07d0e41b379..b1c3ec56162b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9279,6 +9279,12 @@
     githubId = 14135816;
     name = "Geraldo Nascimento";
   };
+  greed = {
+    email = "greedoftheendless@gmail.com";
+    github = "greedoftheendless";
+    githubId = 126356018;
+    name = "Abhijit";
+  };
   gerg-l = {
     email = "gregleyda@proton.me";
     github = "Gerg-L";
diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
new file mode 100644
index 000000000000..aa33132bf01f
--- /dev/null
+++ b/pkgs/by-name/wi/wifitui/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "wifitui";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "shazow";
+    repo = "wifitui";
+    tag = "v${version}";
+    hash = "sha256-MC83hjeCxoP6xp0BfC7gsYZcGzgckWLpxAuXyuhWpn0=";
+  };
+
+  vendorHash = "sha256-SEQPc13cefzT8SyuD3UmNtTDgcrXUGTX54SBrnOHJJw=";
+
+  meta = with lib; {
+    description = "Fast featureful friendly wifi terminal UI";
+    homepage = "https://github.com/shazow/wifitui";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      greed
+      shazow
+    ];
+  };
+}
