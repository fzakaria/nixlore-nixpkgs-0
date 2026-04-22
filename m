From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos-rebuild-ng: don't assert on exact order of calls
Date: Wed, 22 Apr 2026 16:08:07 +0000
Message-ID: <512449.patch.f666e9f83681@nixpkgs.nixlore.dev>
In-Reply-To: <512449@nixpkgs.nixlore.dev>
References: <512449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512449/commits/f666e9f83681577480b6e04b6a47c2d29e72d4f1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on filesystem ordering semantics.
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index bccb2f196970..9b225eca4e84 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -913,7 +913,8 @@ def test_upgrade_channels(mock_run: Mock, mock_geteuid: Mock, tmpdir: Path) -> N
                 check=False,
                 sudo=True,
             ),
-        ]
+        ],
+        any_order=True,
     )
     mock_run.reset_mock()
 
@@ -938,5 +939,6 @@ def test_upgrade_channels(mock_run: Mock, mock_geteuid: Mock, tmpdir: Path) -> N
                 check=False,
                 sudo=False,
             ),
-        ]
+        ],
+        any_order=True,
     )
