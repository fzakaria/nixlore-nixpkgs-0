From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obliteratus: mark as broken on aarch64-{linux,darwin}
Date: Wed, 23 Sep 2026 11:58:56 +0000
Message-ID: <566163.patch.5f85d5854cb3@nixpkgs.nixlore.dev>
In-Reply-To: <566163@nixpkgs.nixlore.dev>
References: <566163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566163/commits/5f85d5854cb3a5d3bee87ae40c6a80bb37666e7d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obliteratus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ob/obliteratus/package.nix b/pkgs/by-name/ob/obliteratus/package.nix
index 3640e4482178..d3417b2f7446 100644
--- a/pkgs/by-name/ob/obliteratus/package.nix
+++ b/pkgs/by-name/ob/obliteratus/package.nix
@@ -104,5 +104,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "obliteratus";
+    # currently broken on aarch64-linux and aarch64-darwin, see https://hydra.nixos.org/build/346387789
+    broken = stdenv.hostPlatform.isAarch64;
   };
 })
