From: "Morgan Helton" <morgan@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awscli2: pin prompt-toolkit to 3.0.51
Date: Thu, 09 Oct 2025 15:03:09 +0000
Message-ID: <450333.patch.7c72ea5aa33c@nixpkgs.nixlore.dev>
In-Reply-To: <450333@nixpkgs.nixlore.dev>
References: <450333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450333/commits/7c72ea5aa33ccdd9502b418de8afc9d9574e7b49
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 10f37af9e2bf..de63b7314b16 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -23,6 +23,13 @@ let
             "test_check_link_response_only" # fails on hydra https://hydra.nixos.org/build/242624087/nixlog/1
           ];
         });
+        prompt-toolkit = prev.prompt-toolkit.overridePythonAttrs (prev: rec {
+          version = "3.0.51";
+          src = prev.src.override {
+            inherit version;
+            hash = "sha256-kxoWLjsn/JDIbxtIux+yxSjCdhR15XycBt4TMRx7VO0=";
+          };
+        });
         python-dateutil = prev.python-dateutil.overridePythonAttrs (prev: rec {
           version = "2.8.2";
           format = "setuptools";
