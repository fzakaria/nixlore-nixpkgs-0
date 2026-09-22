From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] julia_110: fix build w/ glibc-2.44
Date: Tue, 22 Sep 2026 08:07:43 +0000
Message-ID: <565771.patch.9f6fb849f478@nixpkgs.nixlore.dev>
In-Reply-To: <565771@nixpkgs.nixlore.dev>
References: <565771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565771/commits/9f6fb849f478e4def7369528daa9b4d2b52ead71
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index c9a9f09f46d9..941ab55b24f1 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -65,6 +65,13 @@ in
             revert = true;
             hash = "sha256-gXC3LE3AuHMlSdA4dW+rbAhJpSB6ZMaz9X1qrHDPX7Y=";
           })
+          # stackwalk: derive glibc longjmp pointer mangling
+          # https://github.com/JuliaLang/julia/pull/62775
+          # Probably not needed after the next release on this branch (1.10.13+)
+          (fetchpatch2 {
+            url = "https://github.com/JuliaLang/julia/commit/cf08907c8fc7ffc64dc664e2dd7469707824b601.patch";
+            hash = "sha256-Jzjl7aHvfm1Ot5jCcGErbybC6RWRxy4UR6JVxtB65jQ=";
+          })
         ];
       })
       {
