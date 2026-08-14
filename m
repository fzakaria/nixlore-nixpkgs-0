From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchsvnssh: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:26:11 +0000
Message-ID: <552753.patch.b335fcf86026@nixpkgs.nixlore.dev>
In-Reply-To: <552753@nixpkgs.nixlore.dev>
References: <552753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552753/commits/b335fcf86026a80b209663661c123f3174c052c2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchsvnssh/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchsvnssh/default.nix b/pkgs/build-support/fetchsvnssh/default.nix
index a2d6fcef99c3..baba9626bb21 100644
--- a/pkgs/build-support/fetchsvnssh/default.nix
+++ b/pkgs/build-support/fetchsvnssh/default.nix
@@ -24,6 +24,9 @@ lib.fetchers.withNormalizedHash { } (
       expect
     ];
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     inherit outputHash outputHashAlgo;
     outputHashMode = "recursive";
 
