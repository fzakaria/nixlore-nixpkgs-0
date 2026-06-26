From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] darwin.file_cmds: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 06:53:14 +0000
Message-ID: <535508.patch.06add4c94bef@nixpkgs.nixlore.dev>
In-Reply-To: <535508@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508/commits/06add4c94beffca657d93d32fd747924758361c1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix b/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
index ba754ddee3ee..8c61f41b7e74 100644
--- a/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
@@ -70,12 +70,6 @@ let
       typedef int32_t user32_time_t;
       typedef int64_t user64_addr_t;
       typedef int64_t user64_time_t;
-      #elif defined(__x86_64__)
-      /* https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/i386/types.h#L128-L142 */
-      typedef int32_t user32_addr_t;
-      typedef int32_t user32_time_t;
-      typedef int64_t user64_addr_t __attribute__((aligned(8)));
-      typedef int64_t user64_time_t __attribute__((aligned(8)));
       #else
       #error "Tried to build file_cmds for an unsupported architecture"
       #endif
