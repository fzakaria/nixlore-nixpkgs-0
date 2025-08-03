From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] CI: extract the tarball from calamares first
Date: Sun, 03 Aug 2025 13:22:06 +0000
Message-ID: <430636.patch.2e2370848f06@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/2e2370848f06f46653b699f4639856a32965063e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/.github/workflows/ci-neon.yml                           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/ci-neon.yml b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/ci-neon.yml
index a8aa3ad0fd28..8be6d39658cf 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/ci-neon.yml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/ci-neon.yml
@@ -70,6 +70,8 @@ jobs:
             qttools5-dev-tools
       - name: "prepare source"
         uses: actions/checkout@v2
+      - name: "prepare artifacts"
+        run: tar xvzf "$BUILDDIR/calamares.tar.gz" -C / --strip-components 1
       - name: "prepare build"
         id: pre_build
         run: |
