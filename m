From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghui: 0.4.6 -> 0.9.1
Date: Thu, 20 Aug 2026 09:03:35 +0000
Message-ID: <554635.patch.4bc02ae133d6@nixpkgs.nixlore.dev>
In-Reply-To: <554635@nixpkgs.nixlore.dev>
References: <554635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554635/commits/4bc02ae133d6293bfca5b78c69e95b4e3c68d2de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghui/package-lock.json | 703 +++++++++++++------------
 pkgs/by-name/gh/ghui/package.nix       |   6 +-
 2 files changed, 378 insertions(+), 331 deletions(-)

diff --git a/pkgs/by-name/gh/ghui/package-lock.json b/pkgs/by-name/gh/ghui/package-lock.json
index 0128b146e155..6603a52fd794 100644
--- a/pkgs/by-name/gh/ghui/package-lock.json
+++ b/pkgs/by-name/gh/ghui/package-lock.json
@@ -1,59 +1,69 @@
 {
 	"name": "@kitlangton/ghui",
-	"version": "0.4.6",
+	"version": "0.9.1",
 	"lockfileVersion": 3,
 	"requires": true,
 	"packages": {
 		"": {
 			"name": "@kitlangton/ghui",
-			"version": "0.4.6",
+			"version": "0.9.1",
 			"license": "MIT",
 			"workspaces": [
 				".",
 				"packages/*"
 			],
 			"dependencies": {
-				"@effect/atom-react": "4.0.0-beta.59",
-				"@opentui/core": "0.2.1",
-				"@opentui/react": "0.2.1",
-				"effect": "4.0.0-beta.59",
-				"react": "19.2.5",
+				"@effect/atom-react": "4.0.0-beta.90",
+				"@effect/sql-sqlite-bun": "4.0.0-beta.90",
+				"@opentui/core": "0.4.2",
+				"@opentui/react": "0.4.2",
+				"effect": "4.0.0-beta.90",
+				"react": "19.2.7",
 				"scheduler": "0.27.0"
 			},
 			"bin": {
 				"ghui": "bin/ghui.js"
 			},
 			"devDependencies": {
-				"@effect/language-service": "0.85.1",
+				"@effect/language-service": "0.86.2",
 				"@ghui/keymap": "workspace:*",
-				"@types/bun": "1.3.12",
-				"@types/react": "19.2.14",
-				"oxfmt": "0.47.0",
-				"oxlint": "1.62.0",
-				"typescript": "6.0.2"
+				"@types/bun": "1.3.14",
+				"@types/react": "19.2.17",
+				"oxfmt": "0.56.0",
+				"oxlint": "1.71.0",
+				"typescript": "6.0.3"
 			}
 		},
 		"node_modules/@effect/atom-react": {
-			"version": "4.0.0-beta.59",
-			"resolved": "https://registry.npmjs.org/@effect/atom-react/-/atom-react-4.0.0-beta.59.tgz",
-			"integrity": "sha512-VkznQz5c+Z/BLxX+hQNPzPOyUnLQjnbppFSNP7tbPru7HKR4ihzCDC6Xjbx87156MOrZ+JOa6shTMbmvGT5W0w==",
+			"version": "4.0.0-beta.90",
+			"resolved": "https://registry.npmjs.org/@effect/atom-react/-/atom-react-4.0.0-beta.90.tgz",
+			"integrity": "sha512-E1GFtNT+ZeIA3//g+IcbaAfjVAn5VZ08q4/MTEEV/862AlCfia8nRETJqpvVcTEK4X6EnebjTXdWu7tTV9wggg==",
 			"license": "MIT",
 			"peerDependencies": {
-				"effect": "^4.0.0-beta.59",
+				"effect": "^4.0.0-beta.90",
 				"react": "^19.2.4",
 				"scheduler": "*"
 			}
 		},
 		"node_modules/@effect/language-service": {
-			"version": "0.85.1",
-			"resolved": "https://registry.npmjs.org/@effect/language-service/-/language-service-0.85.1.tgz",
-			"integrity": "sha512-EXnJjIy6zQ3nUO/MZ+ynWUb8B895KZPotd1++oTs9JjDkplwM7cb6zo8Zq2zU6piwq+KflO7amXbEfj1UMpHkw==",
+			"version": "0.86.2",
+			"resolved": "https://registry.npmjs.org/@effect/language-service/-/language-service-0.86.2.tgz",
+			"integrity": "sha512-SaPln+8srOqDJDUwNTDmP5e+IYpEDr9+1epGznnsLqu8xvo6VnxyWARdeLpqvZJlb0Pgy9ca7ppqvvdWbHPXAg==",
 			"dev": true,
 			"license": "MIT",
 			"bin": {
 				"effect-language-service": "cli.js"
 			}
 		},
+		"node_modules/@effect/sql-sqlite-bun": {
+			"version": "4.0.0-beta.90",
+			"resolved": "https://registry.npmjs.org/@effect/sql-sqlite-bun/-/sql-sqlite-bun-4.0.0-beta.90.tgz",
+			"integrity": "sha512-Rb9bencgrIfC6yKSHfW8stvDMSl5X2qfiNT6rRykZzfiCbfpAiEzoytjToqVT1PXZZO5pw0koMe7GM6B4XLcyg==",
+			"license": "MIT",
+			"peerDependencies": {
+				"effect": "^4.0.0-beta.90"
+			}
+		},
 		"node_modules/@ghui/keymap": {
 			"resolved": "packages/keymap",
 			"link": true
@@ -63,9 +73,9 @@
 			"link": true
 		},
 		"node_modules/@msgpackr-extract/msgpackr-extract-darwin-arm64": {
-			"version": "3.0.3",
-			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-darwin-arm64/-/msgpackr-extract-darwin-arm64-3.0.3.tgz",
-			"integrity": "sha512-QZHtlVgbAdy2zAqNA9Gu1UpIuI8Xvsd1v8ic6B2pZmeFnFcMWiPLfWXh7TVw4eGEZ/C9TH281KwhVoeQUKbyjw==",
+			"version": "3.0.4",
+			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-darwin-arm64/-/msgpackr-extract-darwin-arm64-3.0.4.tgz",
+			"integrity": "sha512-LCkGo6JDfaBhgST7UpPWgNgLINpcpabaHfyz5OBx75nUYxBsaEPxjnyNjWpeb/xBup/682QnBfRBy2/LvPutZQ==",
 			"cpu": [
 				"arm64"
 			],
@@ -76,9 +86,9 @@
 			]
 		},
 		"node_modules/@msgpackr-extract/msgpackr-extract-darwin-x64": {
-			"version": "3.0.3",
-			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-darwin-x64/-/msgpackr-extract-darwin-x64-3.0.3.tgz",
-			"integrity": "sha512-mdzd3AVzYKuUmiWOQ8GNhl64/IoFGol569zNRdkLReh6LRLHOXxU4U8eq0JwaD8iFHdVGqSy4IjFL4reoWCDFw==",
+			"version": "3.0.4",
+			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-darwin-x64/-/msgpackr-extract-darwin-x64-3.0.4.tgz",
+			"integrity": "sha512-zExlW9zUJKZH/tOtVMttwjKa4Xm/3KcNjnE3dPN92uCktwavMxpgCA3MoJK/DOnTWsQgo224OaST27/mPNAf+w==",
 			"cpu": [
 				"x64"
 			],
@@ -89,9 +99,9 @@
 			]
 		},
 		"node_modules/@msgpackr-extract/msgpackr-extract-linux-arm": {
-			"version": "3.0.3",
-			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-arm/-/msgpackr-extract-linux-arm-3.0.3.tgz",
-			"integrity": "sha512-fg0uy/dG/nZEXfYilKoRe7yALaNmHoYeIoJuJ7KJ+YyU2bvY8vPv27f7UKhGRpY6euFYqEVhxCFZgAUNQBM3nw==",
+			"version": "3.0.4",
+			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-arm/-/msgpackr-extract-linux-arm-3.0.4.tgz",
+			"integrity": "sha512-Tg3yX65f5GbtXLkrYEHE5oibZG9epyYWas7FogTTEJeDEF9JlXJzKgXaNhT3UXlTOeA+AfZpYZYZ0uPj7Cfquw==",
 			"cpu": [
 				"arm"
 			],
@@ -102,9 +112,9 @@
 			]
 		},
 		"node_modules/@msgpackr-extract/msgpackr-extract-linux-arm64": {
-			"version": "3.0.3",
-			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-arm64/-/msgpackr-extract-linux-arm64-3.0.3.tgz",
-			"integrity": "sha512-YxQL+ax0XqBJDZiKimS2XQaf+2wDGVa1enVRGzEvLLVFeqa5kx2bWbtcSXgsxjQB7nRqqIGFIcLteF/sHeVtQg==",
+			"version": "3.0.4",
+			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-arm64/-/msgpackr-extract-linux-arm64-3.0.4.tgz",
+			"integrity": "sha512-dgX0P/9wGPJeHFBG+ZmhgE6bmtMt7NP5CRBGyyktpopdk/mW4POnrpQsSLtKI1dwpc+pPLuXHDh6vvskyQE/sw==",
 			"cpu": [
 				"arm64"
 			],
@@ -115,9 +125,9 @@
 			]
 		},
 		"node_modules/@msgpackr-extract/msgpackr-extract-linux-x64": {
-			"version": "3.0.3",
-			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-x64/-/msgpackr-extract-linux-x64-3.0.3.tgz",
-			"integrity": "sha512-cvwNfbP07pKUfq1uH+S6KJ7dT9K8WOE4ZiAcsrSes+UY55E/0jLYc+vq+DO7jlmqRb5zAggExKm0H7O/CBaesg==",
+			"version": "3.0.4",
+			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-linux-x64/-/msgpackr-extract-linux-x64-3.0.4.tgz",
+			"integrity": "sha512-8TNXMEjJc3QEy7R/x1INhgiU+XakDAFUzBhaz7+Rbrs8NH5UQeHQxxmzsSBJGyV6I1jW79undiQm8tOI+D+8FQ==",
 			"cpu": [
 				"x64"
 			],
@@ -128,9 +138,9 @@
 			]
 		},
 		"node_modules/@msgpackr-extract/msgpackr-extract-win32-x64": {
-			"version": "3.0.3",
-			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-win32-x64/-/msgpackr-extract-win32-x64-3.0.3.tgz",
-			"integrity": "sha512-x0fWaQtYp4E6sktbsdAqnehxDgEc/VwM7uLsRCYWaiGu0ykYdZPiS8zCWdnjHwyiumousxfBm4SO31eXqwEZhQ==",
+			"version": "3.0.4",
+			"resolved": "https://registry.npmjs.org/@msgpackr-extract/msgpackr-extract-win32-x64/-/msgpackr-extract-win32-x64-3.0.4.tgz",
+			"integrity": "sha512-CmCXPQrkbwExx3j946/PtHWHbYJiCRBRDl4BlkRQcJB/YOwQxJRTpoo7aTsortjgoJ1x7opzTSxn7C+ASSLVjQ==",
 			"cpu": [
 				"x64"
 			],
@@ -141,34 +151,35 @@
 			]
 		},
 		"node_modules/@opentui/core": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/core/-/core-0.2.1.tgz",
-			"integrity": "sha512-tXFD2NeznXzZa02yOsQ/D0o/06GBqVrPR7VdmgqI+ZChcS7NY/QgNQGgAZUditW2vezFcxlgTqoCgQaZFqRfGQ==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core/-/core-0.4.2.tgz",
+			"integrity": "sha512-ulx6RMqftf2fm7Itf9e81GcCDMNY6NAhmnKYhllDOMYD+PxYXR+vomy2bxQNV5ow31RE7s8WQFnb7hWTRUbx2g==",
 			"license": "MIT",
 			"dependencies": {
-				"bun-ffi-structs": "0.1.2",
+				"bun-ffi-structs": "0.2.3",
 				"diff": "9.0.0",
 				"marked": "17.0.1",
 				"string-width": "7.2.0",
-				"strip-ansi": "7.1.2",
-				"yoga-layout": "3.2.1"
+				"strip-ansi": "7.1.2"
 			},
 			"optionalDependencies": {
-				"@opentui/core-darwin-arm64": "0.2.1",
-				"@opentui/core-darwin-x64": "0.2.1",
-				"@opentui/core-linux-arm64": "0.2.1",
-				"@opentui/core-linux-x64": "0.2.1",
-				"@opentui/core-win32-arm64": "0.2.1",
-				"@opentui/core-win32-x64": "0.2.1"
+				"@opentui/core-darwin-arm64": "0.4.2",
+				"@opentui/core-darwin-x64": "0.4.2",
+				"@opentui/core-linux-arm64": "0.4.2",
+				"@opentui/core-linux-arm64-musl": "0.4.2",
+				"@opentui/core-linux-x64": "0.4.2",
+				"@opentui/core-linux-x64-musl": "0.4.2",
+				"@opentui/core-win32-arm64": "0.4.2",
+				"@opentui/core-win32-x64": "0.4.2"
 			},
 			"peerDependencies": {
 				"web-tree-sitter": "0.25.10"
 			}
 		},
 		"node_modules/@opentui/core-darwin-arm64": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/core-darwin-arm64/-/core-darwin-arm64-0.2.1.tgz",
-			"integrity": "sha512-vT8rgeNdkzD84wCcS5zmrSVFgR/SjeVr+2FNM/icTjwKh9Jq3cY6UY7/EFck3PRjrmanNu4zw7W5lFKSpMxnPQ==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-darwin-arm64/-/core-darwin-arm64-0.4.2.tgz",
+			"integrity": "sha512-is+O+sS/l3E9cZXyM9pRF1WhqnE+hYSPYoZkbseR9CthJcaWPGi3R3jUJa1cLj325252jWgxVupnDqFUtKg36w==",
 			"cpu": [
 				"arm64"
 			],
@@ -179,9 +190,9 @@
 			]
 		},
 		"node_modules/@opentui/core-darwin-x64": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/core-darwin-x64/-/core-darwin-x64-0.2.1.tgz",
-			"integrity": "sha512-HAH1KeTejs0Z+RChNsNImI1eOlYJabKeAEvLtnn1aiHxvJFpzdAi6d/VrG5WFcxAem6TVRtnKN46gXff26lkig==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-darwin-x64/-/core-darwin-x64-0.4.2.tgz",
+			"integrity": "sha512-ACi42h81DurSeybUAD1XyKT6xmXZcKeTxS54lZFi0CVZh46w0g99vNj8PlQzIFXvvFLT0e0IlRS//eWSWS2zGQ==",
 			"cpu": [
 				"x64"
 			],
@@ -192,12 +203,28 @@
 			]
 		},
 		"node_modules/@opentui/core-linux-arm64": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/core-linux-arm64/-/core-linux-arm64-0.2.1.tgz",
-			"integrity": "sha512-447FI6xolsKbG1eH3hpNGQhQ/8M6FDJIgpiJhX9XXvZGO7vEyN6efyqqIzRF+quafqF69+rT3qK70S1svjwVKA==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-linux-arm64/-/core-linux-arm64-0.4.2.tgz",
+			"integrity": "sha512-RjOx2HcjLRtGSy9WrAGSdr5M9SpJuPifPORpImx6Mciovw0ltnE0uoYjIyor82uf6/LExWC7YA2AcAl+YBxayA==",
+			"cpu": [
+				"arm64"
+			],
+			"license": "MIT",
+			"optional": true,
+			"os": [
+				"linux"
+			]
+		},
+		"node_modules/@opentui/core-linux-arm64-musl": {
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-linux-arm64-musl/-/core-linux-arm64-musl-0.4.2.tgz",
+			"integrity": "sha512-heNciL2ngPU+kq1h01PHLsxn6Fr8iqTFtbxSdVbhaY3XihuIjkuXyEhFeuoa1lsXY7Bb2gpWnX5EQVWnZsAuDQ==",
 			"cpu": [
 				"arm64"
 			],
+			"libc": [
+				"musl"
+			],
 			"license": "MIT",
 			"optional": true,
 			"os": [
@@ -205,9 +232,9 @@
 			]
 		},
 		"node_modules/@opentui/core-linux-x64": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/core-linux-x64/-/core-linux-x64-0.2.1.tgz",
-			"integrity": "sha512-Xdds+HnAbFiylTdxyYhRxPFPnrHm75KTi7QCA1JHU3lb8Sfwrxv3nlYtFhEV798y4osafsghL20Nq5mqVPjizQ==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-linux-x64/-/core-linux-x64-0.4.2.tgz",
+			"integrity": "sha512-9s0s/ooK+AhWP306By3gu+XhzcVEThC2sqKMPK1nQmGDujQhd+xOrtbtfCVcJSx62UzAovC2VNqypvP8vHByOg==",
 			"cpu": [
 				"x64"
 			],
@@ -217,10 +244,26 @@
 				"linux"
 			]
 		},
+		"node_modules/@opentui/core-linux-x64-musl": {
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-linux-x64-musl/-/core-linux-x64-musl-0.4.2.tgz",
+			"integrity": "sha512-Cjv6Bv7l3p/KLNJr5RyqCS0FmRlAGJnkA2IK3S+HkHhCOv/O02S1G+DBUY6POnyjp1eNy95vauustApobhdbig==",
+			"cpu": [
+				"x64"
+			],
+			"libc": [
+				"musl"
+			],
+			"license": "MIT",
+			"optional": true,
+			"os": [
+				"linux"
+			]
+		},
 		"node_modules/@opentui/core-win32-arm64": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/core-win32-arm64/-/core-win32-arm64-0.2.1.tgz",
-			"integrity": "sha512-VEuqX9OSFpw960mibe4OXVmnE43V/VYwB61zoxD5uw7L3jgCiOfrf+W2TuFbcRAgtTD35MypJ53fYxmUcVZc8g==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-win32-arm64/-/core-win32-arm64-0.4.2.tgz",
+			"integrity": "sha512-mfJZrJ0TNPFRZUzXNsxAPe1YdiWsy/vbTl93+yeXGHPI1B8Qnk9V5hpzSxxEyBGhlTHSfGNtgiO+VrrdRC3kZA==",
 			"cpu": [
 				"arm64"
 			],
@@ -231,9 +274,9 @@
 			]
 		},
 		"node_modules/@opentui/core-win32-x64": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/core-win32-x64/-/core-win32-x64-0.2.1.tgz",
-			"integrity": "sha512-ywwRbyjPPEbNe3da+ez4NxIaJWQ79sA2gdepuHKUVdmdxsevdRpAxOHkEpJNtiVvphPc/On9EsP25Hmn5gjYxg==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/core-win32-x64/-/core-win32-x64-0.4.2.tgz",
+			"integrity": "sha512-P2oguG3ng3OMjAdasFSA3GhHaQXtzDUsIRDGbzWFOimpZ/zMemidp+JQ0V8V6XwK6Utk5G0aQ03oBaRCoLyYDw==",
 			"cpu": [
 				"x64"
 			],
@@ -244,9 +287,9 @@
 			]
 		},
 		"node_modules/@opentui/core/node_modules/bun-ffi-structs": {
-			"version": "0.1.2",
-			"resolved": "https://registry.npmjs.org/bun-ffi-structs/-/bun-ffi-structs-0.1.2.tgz",
-			"integrity": "sha512-Lh1oQAYHDcnesJauieA4UNkWGXY9hYck7OA5IaRwE3Bp6K2F2pJSNYqq+hIy7P3uOvo3km3oxS8304g5gDMl/w==",
+			"version": "0.2.3",
+			"resolved": "https://registry.npmjs.org/bun-ffi-structs/-/bun-ffi-structs-0.2.3.tgz",
+			"integrity": "sha512-pgJiXP+hEgFo9qG51J6ItfY4ocs3vniwNzJ9WhoakB3QB2GdzQxX2EXssentPYlB2hOfJrTjO6iIQkWYzUodpg==",
 			"license": "MIT",
 			"peerDependencies": {
 				"typescript": "^5"
@@ -267,24 +310,24 @@
 			}
 		},
 		"node_modules/@opentui/react": {
-			"version": "0.2.1",
-			"resolved": "https://registry.npmjs.org/@opentui/react/-/react-0.2.1.tgz",
-			"integrity": "sha512-kHxNHqukauhf1StjuGV36DoR42dBPxU3YVj1wo/V2SOumC/enF6zxBnnsWC3EUWqxLKnMkufh38AvHL3EJ1Taw==",
+			"version": "0.4.2",
+			"resolved": "https://registry.npmjs.org/@opentui/react/-/react-0.4.2.tgz",
+			"integrity": "sha512-SsteuclEw72gUBzp/mZjADSNS1jJJr4htB89euicn+Atl62ZvO22wuLE9hBFDCpumtgG3sbSe+7XtV6vW1orXA==",
 			"license": "MIT",
 			"dependencies": {
-				"@opentui/core": "0.2.1",
-				"react-reconciler": "^0.32.0"
+				"@opentui/core": "0.4.2",
+				"react-reconciler": "^0.33.0"
 			},
 			"peerDependencies": {
-				"react": ">=19.0.0",
+				"react": ">=19.2.0",
 				"react-devtools-core": "^7.0.1",
 				"ws": "^8.18.0"
 			}
 		},
 		"node_modules/@oxfmt/binding-android-arm-eabi": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-android-arm-eabi/-/binding-android-arm-eabi-0.47.0.tgz",
-			"integrity": "sha512-KrMQRdMi/upr81qT4ijK6X6BNp6jqpMY7FwILQnwIy9QLc3qpnhUx5rsCLGzn4ewsCQ0CNAspN2ogmP1GXLyLw==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-android-arm-eabi/-/binding-android-arm-eabi-0.56.0.tgz",
+			"integrity": "sha512-CSCxi7ovYojgfdPOdUb9T508HKeAdDIKeRGg7x8IZwVJrWz9gVgX7MbUnFqtQAE4QvoNo07mj2JlwnOzJw4qqA==",
 			"cpu": [
 				"arm"
 			],
@@ -299,9 +342,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-android-arm64": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-android-arm64/-/binding-android-arm64-0.47.0.tgz",
-			"integrity": "sha512-r4ixS/PeUpAFKgrpDoZ5pSkthjZzVzKd95525Aazj+aOv9H4ulK5zYHGb7wFY5n5kZxHK8TbOJUZgoEb1ohddQ==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-android-arm64/-/binding-android-arm64-0.56.0.tgz",
+			"integrity": "sha512-HYJFnd+PkDwf6S9ZPGzXXtjNqvRWFnnhdbWaouh4mi/SxU8wmDuzlMn3xo/wDTGnr4Q1VA7ZzOaE/D4biW0W6A==",
 			"cpu": [
 				"arm64"
 			],
@@ -316,9 +359,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-darwin-arm64": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-darwin-arm64/-/binding-darwin-arm64-0.47.0.tgz",
-			"integrity": "sha512-CLWxiKpMl+195cm09CuaWEhJK0CirRkoMa07aR9+9AFPat2LfIKtwx1JqxZM0MTvcMe6+adlJNdVL6jdInvq3g==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-darwin-arm64/-/binding-darwin-arm64-0.56.0.tgz",
+			"integrity": "sha512-sftR/bEOr+t1gs+evwsHi/Xbq2FAPA2uU3VMr8n6ZU9PoK/IMSfnfu7+OEe/uy1+knhrFl4Wvy7Vkm3uo9mJ7g==",
 			"cpu": [
 				"arm64"
 			],
@@ -333,9 +376,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-darwin-x64": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-darwin-x64/-/binding-darwin-x64-0.47.0.tgz",
-			"integrity": "sha512-Xq5fjTYDC50faUeLSm0rZdBqoTgleXEdD7NpJdARtQIczkCJn3xNjMUSQQkUmh4CtxkKTNL68lytcOK3e/osgg==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-darwin-x64/-/binding-darwin-x64-0.56.0.tgz",
+			"integrity": "sha512-z66SdjLqa3MUPKvTp3Mbb5nSjKSbnYxJGeB+Wx987s8T5hPcIRiBMfnJ6zcPgYtQn3x5xjvdzNVkXrSeYH6ZFg==",
 			"cpu": [
 				"x64"
 			],
@@ -350,9 +393,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-freebsd-x64": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-freebsd-x64/-/binding-freebsd-x64-0.47.0.tgz",
-			"integrity": "sha512-QOU9ZIJ52p5askcEC0QJvvr8trHAWoonul8bgISo6gYUL3s50zkqafBYcNAr9LJZQbsZtPfIWHk9+5+nUp1qJQ==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-freebsd-x64/-/binding-freebsd-x64-0.56.0.tgz",
+			"integrity": "sha512-t2tkrV1vtZyaItSQ71dTi2ZVKZEI39b/LqLT12V5KMfIeXK6N32TUC1jhOXKVQmhECq9j2ZXMQV3JeT1kh9Vmg==",
 			"cpu": [
 				"x64"
 			],
@@ -367,9 +410,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-arm-gnueabihf": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-0.47.0.tgz",
-			"integrity": "sha512-oJxDM1aBhPvz9gmElBv8UpxyiqhwfjcbrSxT5F0xtuUzY6dQI27/AQPIt3eu3Z5Yvn0kQl5R7MA3Z+MbnRvCBw==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-0.56.0.tgz",
+			"integrity": "sha512-+gCy+Tp3RHeXQ9y/QrS76lXIpZkbziTyp6hIgjB2MssCwfMph3vG/GEfkhO34Rai1vhYIaUkvv8UT1BcDorJPw==",
 			"cpu": [
 				"arm"
 			],
@@ -384,9 +427,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-arm-musleabihf": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-0.47.0.tgz",
-			"integrity": "sha512-g8Lh50VS4ibGz2q6v7r9UZY4D0dM16SdrFYOMzhqIoCwGcai8VMIRUAcqn1/jlCsOOzUXJ741+kCeJt0cofakQ==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-0.56.0.tgz",
+			"integrity": "sha512-0kKkVvQ2I+FJ2sxQyUu1zJ0yWP5kcWse/yVFnGQSFCXMwSSkfEaUGu0dW774O7nyy3jrcBGap7OSc8dZmU/CdA==",
 			"cpu": [
 				"arm"
 			],
@@ -401,9 +444,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-arm64-gnu": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-0.47.0.tgz",
-			"integrity": "sha512-YrNT1vQ0asaXoRbrvYENPqmBfOQ9Xr8enPNOULeYfg44VjCcrUowFy5QZr+WawE0zyP8cH9e9Gxxg0fDEFzhcg==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-0.56.0.tgz",
+			"integrity": "sha512-npkA2siMbyWRh+wEhi1aTAx4RirukGcGNt8V4Ch86pG+xU9aurqS1MZOnKYMu03ISwat3rB6zkQx51SsB9obNw==",
 			"cpu": [
 				"arm64"
 			],
@@ -421,9 +464,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-arm64-musl": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm64-musl/-/binding-linux-arm64-musl-0.47.0.tgz",
-			"integrity": "sha512-IxtQC/sbBi4ubbY+MdwdanRWrG9InQJVZqyMsBa5IUaQcnSg86gQme574HxXMC1p4bo4YhV99zQ+wNnGCvEgzw==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-arm64-musl/-/binding-linux-arm64-musl-0.56.0.tgz",
+			"integrity": "sha512-UekqOjGkV4/MkqreCV9SPIB2jlR3/HbXrmhV1rVXJZ9wfDXMyCMriLtq3tHqLY4PkbVWNtfcm1kMojJ26KLSJw==",
 			"cpu": [
 				"arm64"
 			],
@@ -441,9 +484,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-ppc64-gnu": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-0.47.0.tgz",
-			"integrity": "sha512-EWXEhOMbWO0q6eJSbu0QLkU8cKi0ljlYLngeDs2Ocu/pm1rrLwyQiYzlFbdnMRURI4w9ndr1sI9rSbhlJ5o23Q==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-0.56.0.tgz",
+			"integrity": "sha512-XSzveSpeZMD5XJpew5lRFVtNnT04xd3rJxENXmk7wkZzN9oWzv2aFJyoNDhOtoz69BYaS/fg4SYl+CfEZRpB0Q==",
 			"cpu": [
 				"ppc64"
 			],
@@ -461,9 +504,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-riscv64-gnu": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-0.47.0.tgz",
-			"integrity": "sha512-tZrjS11TUiDuEpRaqdk8K9F9xETRyKXfuZKmdeW+Gj7coBnm7+8sBEfyt033EAFEQSlkniAXvBLh+Qja2ioGBQ==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-0.56.0.tgz",
+			"integrity": "sha512-EkQ0nJa7k7HDDIVuPF7WY+k4k+bzdclLYtyIXNt7/OqVghfNiMym6YGppFBgx1XRIHW6QylxBz5OogumPjPJbQ==",
 			"cpu": [
 				"riscv64"
 			],
@@ -481,9 +524,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-riscv64-musl": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-0.47.0.tgz",
-			"integrity": "sha512-KBFy+2CFKUCZzYwX2ZOPQKck1vjQbz+hextuc19G4r0WRJwadfAeuQMQRQvB+Ivc8brlbOVg7et8K7E467440g==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-0.56.0.tgz",
+			"integrity": "sha512-dyjAGW8jKRge0ik6U/dgvQG0nVpA3iBlRskQTz5qJLvQWIrySxX5jpqzPetLBNIIZ231KA82fDdi1nLTk8ENCw==",
 			"cpu": [
 				"riscv64"
 			],
@@ -501,9 +544,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-s390x-gnu": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-0.47.0.tgz",
-			"integrity": "sha512-REUPFKVGSiK99B+9eaPhluEVglzaoj/SMykNC5SUiV2RSsBfV5lWN7Y0iCIc251Wz3GaeAGZsJ/zj3gjarxdFg==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-0.56.0.tgz",
+			"integrity": "sha512-60ZGH3LtfqlW8X6vcLdSFY4lvCQYINurttYBKaALnHCDVAUCYJ1LsUgS6p1XOzVlzEDx3yNUZvDF1Lvt59zoZw==",
 			"cpu": [
 				"s390x"
 			],
@@ -521,9 +564,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-x64-gnu": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-x64-gnu/-/binding-linux-x64-gnu-0.47.0.tgz",
-			"integrity": "sha512-KVftVSVEDeIfRW3TIeLe3aNI/iY4m1fu5mDwHcisKMZSCMKLkrhFsjowC7o9RoqNPxbbglm2+/6KAKBIts2t0Q==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-x64-gnu/-/binding-linux-x64-gnu-0.56.0.tgz",
+			"integrity": "sha512-u1suj1tgJHK4ZqB7buCtdbNef2n8+d0lXTPJwLHNmtyK6p+DTpsaoDvmqhQrA56fgKYv4LuRxNtL8YooebKOew==",
 			"cpu": [
 				"x64"
 			],
@@ -541,9 +584,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-linux-x64-musl": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-x64-musl/-/binding-linux-x64-musl-0.47.0.tgz",
-			"integrity": "sha512-DTsmGEaA2860Aq5VUyDO8/MT9NFxwVL93RnRYmpMwK6DsSkThmvEpqoUDDljziEpAedMRG19SCogrNbINSbLUQ==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-linux-x64-musl/-/binding-linux-x64-musl-0.56.0.tgz",
+			"integrity": "sha512-aYGLvlQHt80y+qKEtfJY/Nm27G0125Lv+qyh9SJ4Cjc6lXnXjD+ndfhqQnbV24POpMi7rNRi0jvx/0d70FRpCQ==",
 			"cpu": [
 				"x64"
 			],
@@ -561,9 +604,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-openharmony-arm64": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-openharmony-arm64/-/binding-openharmony-arm64-0.47.0.tgz",
-			"integrity": "sha512-8r5BDro7fLOBoq1JXHLVSs55OlrxQhEso4HVo0TcY7OXJUPYfjPoOaYL5us+yIwqyP9rQwN+rxuiNFSmaxSuOQ==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-openharmony-arm64/-/binding-openharmony-arm64-0.56.0.tgz",
+			"integrity": "sha512-H/re/gO+7ysVc+kywHNuzY3C33EN9sQcZhg0kp1ZwOZl7y998ZE5mhnBiuGR/nYI0pqLL5xQfrHVUOJ/cIJsCA==",
 			"cpu": [
 				"arm64"
 			],
@@ -578,9 +621,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-win32-arm64-msvc": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-0.47.0.tgz",
-			"integrity": "sha512-qtz/gzm8IjSPUlseZ0ofW8zyHLoZsuP5HTfcGGkWkUblB89JT8GNYH3ICqjbDsqsGqXum0/ZndXTFplSdXFIcg==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-0.56.0.tgz",
+			"integrity": "sha512-6qLNXfXmtAs8jXDvYMkxk6Wec5SUJoew+ZX1uOZmqaR7ks0EJFbAohuOCELDyJMWyVlxotVG8Xf8m74Bfq0O2w==",
 			"cpu": [
 				"arm64"
 			],
@@ -595,9 +638,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-win32-ia32-msvc": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-0.47.0.tgz",
-			"integrity": "sha512-5vIcdcIDE7nCx+MXN6sm8kbC4zajDB31E86rez4i45iHNH/2NjdKlJ720xcHTr3eeiMcttCGPHPhE1TjtBDGZw==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-0.56.0.tgz",
+			"integrity": "sha512-UXEXuKphAe15bsob4AswNMArCw38XSmUIs3wk1s6e6MX9OWGW/IRWU95s1hZDiVg09STy1jHgyN2qkqbu1FT0w==",
 			"cpu": [
 				"ia32"
 			],
@@ -612,9 +655,9 @@
 			}
 		},
 		"node_modules/@oxfmt/binding-win32-x64-msvc": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/@oxfmt/binding-win32-x64-msvc/-/binding-win32-x64-msvc-0.47.0.tgz",
-			"integrity": "sha512-Sr59Y5ms54ONBjxFeWhVlGyQcHXxcl9DxC23f6yXlRkcos7LXBLoO+KDfxexjHIOZh7cWqrWduzvUjJ+pHp8cQ==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/@oxfmt/binding-win32-x64-msvc/-/binding-win32-x64-msvc-0.56.0.tgz",
+			"integrity": "sha512-HPyNDjky+NIOuaMvHZflR+kst3YWdUOH2JUQYkf99grqZ5mEBTQM6h9iGy501Z8Xt5xMScrwHOuVCOlqDrktRw==",
 			"cpu": [
 				"x64"
 			],
@@ -629,9 +672,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-android-arm-eabi": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.62.0.tgz",
-			"integrity": "sha512-pKsthNECyvJh8lPTICz6VcwVy2jOqdhhsp1rlxCkhgZR47aKvXPmaRWQDv+zlXpRae4qm1MaaTnutkaOk5aofg==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.71.0.tgz",
+			"integrity": "sha512-ImGmd1njEg4FEJH03jhRnveEegtO3czCtfptvaHivKAZQIYATbVFBrrzbaYMYv0oJioTnxZAZVSyV+oL7W8S2g==",
 			"cpu": [
 				"arm"
 			],
@@ -646,9 +689,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-android-arm64": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.62.0.tgz",
-			"integrity": "sha512-b1AUNViByvgmR2xJDubvLIr+dSuu3uraG7bsAoKo+xrpspPvu6RIn6Fhr2JUhobfep3jwUTy18Huco6GkwdvGQ==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.71.0.tgz",
+			"integrity": "sha512-4A5BEexBrwY1YFF8Kiq/lp/wQPRG79G3BWIE1FuWaM5MvmpYSd+7ZySVcKkHdwo0UDzdQGddp6pD9mpctMqLnw==",
 			"cpu": [
 				"arm64"
 			],
@@ -663,9 +706,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-darwin-arm64": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.62.0.tgz",
-			"integrity": "sha512-iG+Tvf70UJ6otfwFYIHk36Sjq9cpPP5YLxkoggANNRtzgi3Tj3g8q6Ybqi6AtkU3+yg9QwF7bDCkCS6bbL4PCg==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.71.0.tgz",
+			"integrity": "sha512-9wJA9GJulLwS2usU3CEisI/ESDO1n1z9eyTCvApMDrAkbJ1ve0mORgTMjcWWsKxkzkeZ2N/Gpra5IQE7x8tYgQ==",
 			"cpu": [
 				"arm64"
 			],
@@ -680,9 +723,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-darwin-x64": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.62.0.tgz",
-			"integrity": "sha512-oOWI6YPPr5AJUx+yIDlxmuUbQjS5gZX3OH3QisawYvsZgLiQVvZtR0rPBcJTxLWqt2ClrWg0DlSrlUiG5SQNHg==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.71.0.tgz",
+			"integrity": "sha512-PlLCjS06V0PeJMAJwzjrExw1sYNW9Gch3JtNlcwwZDXGlTYDuwHNN89zYH8LTXFfgkVtsYvs2nv0FqrzyuFDzg==",
 			"cpu": [
 				"x64"
 			],
@@ -697,9 +740,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-freebsd-x64": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.62.0.tgz",
-			"integrity": "sha512-dLP33T7VLCmLVv4cvjkVX+rmkcwNk2UfxmsZPNur/7BQHoQR60zJ7XLiRvNUawlzn0u8ngCa3itjEG73MAMa/w==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.71.0.tgz",
+			"integrity": "sha512-Lhil7bWre0ncxbUoDoxfS0JzpTz17BRQKW7iwoAUY8GJ66+WwJEfYPCFJ1P0WgVZR5/O/b3Q2pENlHOjeXLOGQ==",
 			"cpu": [
 				"x64"
 			],
@@ -714,9 +757,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-arm-gnueabihf": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.62.0.tgz",
-			"integrity": "sha512-fl//LWNks6qo9chNY60UDYyIwtp7a5cEx4Y/rHPjaarhuwqx6jtbzEpD5V5AqmdL4a6Y5D8zeXg5HF2Cr0QmSQ==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.71.0.tgz",
+			"integrity": "sha512-Oo9/L58PYD3RC0x05d2upAPLllHytTjHQGsnC06P6Ynn7jKkp5mdImQxXdJ3+FnBaKspNpGogzgVsi6g872LiA==",
 			"cpu": [
 				"arm"
 			],
@@ -731,9 +774,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-arm-musleabihf": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.62.0.tgz",
-			"integrity": "sha512-i5vkAuxvueTODV3J2dL61/TXewDHhMFKvtD156cIsk7GsdfiAu7zW7kY0NJXhKeFHeiMZIh7eFNjkPYH6J47HQ==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.71.0.tgz",
+			"integrity": "sha512-mSHfyfgJrEbyIR29ejaeS50BdPk+GoNPlC1dckpDiUZbJAIel68sjSMdOt4WY0/gva+ECC7FNITQkxMJU+vSBw==",
 			"cpu": [
 				"arm"
 			],
@@ -748,9 +791,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-arm64-gnu": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.62.0.tgz",
-			"integrity": "sha512-QwN19LLuIGuOjEflSeJkZmOTfBdBMlTmW8xbMf8TZhjd//cxVNYQPq75q7oKZBJc6hRx3gY7sX0Egc8cEIFZYg==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.71.0.tgz",
+			"integrity": "sha512-n9yY4M2tiy3aij4AqtlnspzpfdpeT5JQfK2/w2d8oyp5W0FRwOb1dIeX99nORNcxGr08iD9bH8N5XFz3I2iy8w==",
 			"cpu": [
 				"arm64"
 			],
@@ -768,9 +811,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-arm64-musl": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.62.0.tgz",
-			"integrity": "sha512-8eCy3FCDuWUM5hWujAv6heMvfZPbcCOU3SdQUAkixZLu5bSzOkNfirJiLGoQFO943xceOKkiQRMQNzH++jM3WA==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.71.0.tgz",
+			"integrity": "sha512-fJZrs5sDZtTaPIOiemRQQmo82Ezy+vOGXemPc4Ok7iVVsYsFa7SlW6Z5XN819VfsqBHRm3NJ3rTdnR8+bJYJdQ==",
 			"cpu": [
 				"arm64"
 			],
@@ -788,9 +831,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-ppc64-gnu": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.62.0.tgz",
-			"integrity": "sha512-NjQ7K7tpTPDe9J+yq8p/s/J0E7lRCkK2uDBDqvT4XIT6f4Z0tlnr59OBg/WcrmVHER1AbrcfyxhGTXgcG8ytWg==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.71.0.tgz",
+			"integrity": "sha512-cwl7VKGERIy9p+G+AvZdfy/06q0aHXaTt/mMRReC751iuNYJgqKjB7NydXSS30nBT9vtr2tunciOtrR4fD6FUA==",
 			"cpu": [
 				"ppc64"
 			],
@@ -808,9 +851,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-riscv64-gnu": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.62.0.tgz",
-			"integrity": "sha512-oKZed9gmSwze29dEt3/Wnsv6l/Ygw/FUst+8Kfpv2SGeS/glEoTGZAMQw37SVyzFV76UTHJN2snGgxK2t2+8ow==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.71.0.tgz",
+			"integrity": "sha512-eZ8ieVXvzGi8jr7+ybQGPK2STw3mldfxZlgA2738iflfB/rzA69sE6m5rDRpQaxC7dpm745Enlh1Tod0QAk9Gg==",
 			"cpu": [
 				"riscv64"
 			],
@@ -828,9 +871,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-riscv64-musl": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.62.0.tgz",
-			"integrity": "sha512-gBjBxQ+9lGpAYq+ELqw0w8QXsBnkZclFc7GRX2r0LnEVn3ZTEqeIKpKcGjucmp76Q53bvJD0i4qBWBhcfhSfGA==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.71.0.tgz",
+			"integrity": "sha512-puMDbQYe6+NXwfMusojoA7CXGn2b3utukmd23PQqc1E3XhVCwyZ+FueSMzDYeNgDV2dUfIVXAAKZBcFDeCL6sA==",
 			"cpu": [
 				"riscv64"
 			],
@@ -848,9 +891,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-s390x-gnu": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.62.0.tgz",
-			"integrity": "sha512-Ew2Kxs9EQ9/mbAIJ2hvocMC0wsOu6YKzStI2eFBDt+Td5O8seVC/oxgRIHqCcl5sf5ratA1nozQBAuv7tphkHg==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.71.0.tgz",
+			"integrity": "sha512-4NJLxBs1ujISCt3L/1FcywLs73PWtJuw+piD6feK2V6h6OS6P7xu9/sWt1DTRLibe6QCzmfZzmM/2HPORoV/Lg==",
 			"cpu": [
 				"s390x"
 			],
@@ -868,9 +911,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-x64-gnu": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.62.0.tgz",
-			"integrity": "sha512-5z25jcAA0gfKyVwz71A0VXgaPlocPoTAxhlv/hgoK6tlCrfoNuw7haWbDHvGMfjXhdic4EqVXGRv5XsTqFnbRQ==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.71.0.tgz",
+			"integrity": "sha512-cFDaiR8L3430qp88tfZnvFlt3KotFhR/DlbIL0nHOMMYiG/9Wy4l+6f7t8G8pTa9bd8Lt8+M0y/qjRQ/xcB74g==",
 			"cpu": [
 				"x64"
 			],
@@ -888,9 +931,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-linux-x64-musl": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.62.0.tgz",
-			"integrity": "sha512-IWpHmMB6ZDllPvqWDkG6AmXrN7JF5e/c4g/0PuURsmlK+vHoYZPB70rr4u1bn3I4LsKCSpqqfveyx6UCOC8wdg==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.71.0.tgz",
+			"integrity": "sha512-orfixdt76KlpNly9z0PkWBBNfwjKz+JFVLP/7wnVchlKNU9Dpt9InU/ZggeSej6fC7qwHmHNOGlhLnQXcYoGuA==",
 			"cpu": [
 				"x64"
 			],
@@ -908,9 +951,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-openharmony-arm64": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.62.0.tgz",
-			"integrity": "sha512-fjlSxxrD5pA594vkyikCS9MnPRjQawW6/BLgyTYkO+73wwPlYjkcZ7LSd974l0Q2zkHQmu4DPvJFLYA7o8xrxQ==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.71.0.tgz",
+			"integrity": "sha512-9emQu2lAp6yhPB3XuI+++vR+l/o6JR1X+EpxwcumPdQXBWXEPAsquPGL7l158EqU8SebQMXTUa/S5zN98juyHw==",
 			"cpu": [
 				"arm64"
 			],
@@ -925,9 +968,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-win32-arm64-msvc": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.62.0.tgz",
-			"integrity": "sha512-EiFXr8loNS0Ul3Gu80+9nr1T8jRmnKocqmHHg16tj5ZqTgUXyb97l2rrspVHdDluyFn9JfR4PoJFdNzw4paHww==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.71.0.tgz",
+			"integrity": "sha512-bd5kI8spYwTm3BILDtGhi73zoup5dw8MlPQNT8YB3BD5UIsjNe3K9/4ctrzQMX4SZMoK5HgzVLkLJzacEXB7fA==",
 			"cpu": [
 				"arm64"
 			],
@@ -942,9 +985,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-win32-ia32-msvc": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.62.0.tgz",
-			"integrity": "sha512-IgOFvL73li1bFgab+hThXYA0N2Xms2kV2MvZN95cebV+fmrZ9AVui1JSxfeeqRLo3CpPxKZlzhyq4G0cnaAvIw==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.71.0.tgz",
+			"integrity": "sha512-W4HvOHGzVLHcrmFu+bMrJlho+/yrlX5ZNdJZqGe8MEldkQG+RHYhxxad9P4jvWAYFmIqUA5i9DQ8QsJqSU9GIw==",
 			"cpu": [
 				"ia32"
 			],
@@ -959,9 +1002,9 @@
 			}
 		},
 		"node_modules/@oxlint/binding-win32-x64-msvc": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.62.0.tgz",
-			"integrity": "sha512-6hMpyDWQ2zGA1OXFKBrdYMUveUCO8UJhkO6JdwZPd78xIdHZNhjx+pib+4fC2Cljuhjyl0QwA2F3df/bs4Bp6A==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.71.0.tgz",
+			"integrity": "sha512-D2kyEIPHk/G/wiZLnwTVC/sVst+T/lKldVOjAFpgTIBUAOlry72e5OiapDbDBF4LfJLkN5ypJb/8Eu6yJzkveQ==",
 			"cpu": [
 				"x64"
 			],
@@ -982,29 +1025,29 @@
 			"license": "MIT"
 		},
 		"node_modules/@types/bun": {
-			"version": "1.3.12",
-			"resolved": "https://registry.npmjs.org/@types/bun/-/bun-1.3.12.tgz",
-			"integrity": "sha512-DBv81elK+/VSwXHDlnH3Qduw+KxkTIWi7TXkAeh24zpi5l0B2kUg9Ga3tb4nJaPcOFswflgi/yAvMVBPrxMB+A==",
+			"version": "1.3.14",
+			"resolved": "https://registry.npmjs.org/@types/bun/-/bun-1.3.14.tgz",
+			"integrity": "sha512-h1hFqFVcvAvD9j9K7ZW7vd82aSA+rTdznZa+5bwvCwqSB1jmmfLcbIWhOLx1/+boy/xmjgCs/OMUL8hRJSmnPw==",
 			"dev": true,
 			"license": "MIT",
 			"dependencies": {
-				"bun-types": "1.3.12"
+				"bun-types": "1.3.14"
 			}
 		},
 		"node_modules/@types/node": {
-			"version": "25.9.1",
-			"resolved": "https://registry.npmjs.org/@types/node/-/node-25.9.1.tgz",
-			"integrity": "sha512-xfrlY7UD5rMJk3ZVJP8BNzS28J36YJg+xp+LPXV1TdWxr8uMH5A860QNxYDGQe/ylDSgjxE52Q9VnO7p75tJxg==",
+			"version": "26.5.0",
+			"resolved": "https://registry.npmjs.org/@types/node/-/node-26.5.0.tgz",
+			"integrity": "sha512-dVSGpriSoCgz8WnDNTuSSuSv1PC/ALXihO4ulRZt7Md8k9mlbdin3lGOcDE8SnWOgf513ByWlXd7BK4azmyg/A==",
 			"dev": true,
 			"license": "MIT",
 			"dependencies": {
-				"undici-types": ">=7.24.0 <7.24.7"
+				"undici-types": "~8.9.0"
 			}
 		},
 		"node_modules/@types/react": {
-			"version": "19.2.14",
-			"resolved": "https://registry.npmjs.org/@types/react/-/react-19.2.14.tgz",
-			"integrity": "sha512-ilcTH/UniCkMdtexkoCN0bI7pMcJDvmQFPvuPvmEaYA/NSfFTAgdUSLAoVjaRJm7+6PvcM+q1zYOwS4wTYMF9w==",
+			"version": "19.2.17",
+			"resolved": "https://registry.npmjs.org/@types/react/-/react-19.2.17.tgz",
+			"integrity": "sha512-MXfmqaVPEVgkBT/aY0aGCkRWWtByiYQXo3xdQ8r5RzuFrPiRn8Gar2tQdXSUQ2GKV3bkXckek89V8wQBY2Q/Aw==",
 			"dev": true,
 			"license": "MIT",
 			"dependencies": {
@@ -1012,9 +1055,9 @@
 			}
 		},
 		"node_modules/ansi-regex": {
-			"version": "6.2.2",
-			"resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.2.2.tgz",
-			"integrity": "sha512-Bq3SmSpyFHaWjPk8If9yc6svM8c56dB5BAtW4Qbw5jHTwwXXcTLoRMkpDJp6VL0XzlWaCHTXrkFURMYmD0sLqg==",
+			"version": "6.3.0",
+			"resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-6.3.0.tgz",
+			"integrity": "sha512-WpDfL7NO6j7tH88IDBNVdUJxDh9nmCteAVW9dsep846XdwF4naCBK+/tGLX3KJgcpgMRXCFlTM2hKGoK9FsdrQ==",
 			"license": "MIT",
 			"engines": {
 				"node": ">=12"
@@ -1024,9 +1067,9 @@
 			}
 		},
 		"node_modules/bun-types": {
-			"version": "1.3.12",
-			"resolved": "https://registry.npmjs.org/bun-types/-/bun-types-1.3.12.tgz",
-			"integrity": "sha512-HqOLj5PoFajAQciOMRiIZGNoKxDJSr6qigAttOX40vJuSp6DN/CxWp9s3C1Xwm4oH7ybueITwiaOcWXoYVoRkA==",
+			"version": "1.3.14",
+			"resolved": "https://registry.npmjs.org/bun-types/-/bun-types-1.3.14.tgz",
+			"integrity": "sha512-4N0ig0fEomHt5R0KCFWjovxow98rIoRwKolrYdCcknNwMekCXRnWEUvgu5soYV8QXtVsrUD8B95MBOZGPvr6KQ==",
 			"dev": true,
 			"license": "MIT",
 			"dependencies": {
@@ -1060,21 +1103,21 @@
 			}
 		},
 		"node_modules/effect": {
-			"version": "4.0.0-beta.59",
-			"resolved": "https://registry.npmjs.org/effect/-/effect-4.0.0-beta.59.tgz",
-			"integrity": "sha512-xyUDLeHSe8d6lWGOvR6Fgn2HL6gYeTZ/S4Jzk9uc4ZUxMPPsNZlNXrvk0C7/utQFzeX7uAWcVnG2BjbA0SRoAA==",
+			"version": "4.0.0-beta.90",
+			"resolved": "https://registry.npmjs.org/effect/-/effect-4.0.0-beta.90.tgz",
+			"integrity": "sha512-A0U3OE+2oyK/iFG6VYbFj9gwjJ7rFXjgP7qV+m7n/4lOREp9Lfk1///SlGCpX7HRueOCZO1l7aW0KByXuJeiPA==",
 			"license": "MIT",
 			"dependencies": {
 				"@standard-schema/spec": "^1.1.0",
-				"fast-check": "^4.6.0",
+				"fast-check": "^4.8.0",
 				"find-my-way-ts": "^0.1.6",
-				"ini": "^6.0.0",
+				"ini": "^7.0.0",
 				"kubernetes-types": "^1.30.0",
-				"msgpackr": "^1.11.9",
+				"msgpackr": "^2.0.1",
 				"multipasta": "^0.2.7",
 				"toml": "^4.1.1",
-				"uuid": "^13.0.0",
-				"yaml": "^2.8.3"
+				"uuid": "^14.0.0",
+				"yaml": "^2.9.0"
 			}
 		},
 		"node_modules/emoji-regex": {
@@ -1084,9 +1127,9 @@
 			"license": "MIT"
 		},
 		"node_modules/fast-check": {
-			"version": "4.8.0",
-			"resolved": "https://registry.npmjs.org/fast-check/-/fast-check-4.8.0.tgz",
-			"integrity": "sha512-GOJ158CUMnN6cSahsv4+ExARvIDuzzinFjkp0E9WtiBa5zcVeLozVkWaE4IzFcc+Y48Wp1EDlUZsXRyAztQcSg==",
+			"version": "4.9.0",
+			"resolved": "https://registry.npmjs.org/fast-check/-/fast-check-4.9.0.tgz",
+			"integrity": "sha512-7ms6T7SybUev/PQITciI0yLM2pOSFy5zpG8Ty7tQofcVaQUvrMXp6CBwqF6fThLCLOrfBtuHAtwq6Yu4XPCllg==",
 			"funding": [
 				{
 					"type": "individual",
@@ -1124,12 +1167,12 @@
 			}
 		},
 		"node_modules/ini": {
-			"version": "6.0.0",
-			"resolved": "https://registry.npmjs.org/ini/-/ini-6.0.0.tgz",
-			"integrity": "sha512-IBTdIkzZNOpqm7q3dRqJvMaldXjDHWkEDfrwGEQTs5eaQMWV+djAhR+wahyNNMAa+qpbDUhBMVt4ZKNwpPm7xQ==",
+			"version": "7.0.0",
+			"resolved": "https://registry.npmjs.org/ini/-/ini-7.0.0.tgz",
+			"integrity": "sha512-ifK0CgjALofS5bkrcTy4RaQ9Vx2Knf/eLeIO+NaswQEpH1UblrtTSCIvN71qQDMq0PeQ/SSPojvEJp9vvvfr+w==",
 			"license": "ISC",
 			"engines": {
-				"node": "^20.17.0 || >=22.9.0"
+				"node": "^22.22.2 || ^24.15.0 || >=26.0.0"
 			}
 		},
 		"node_modules/kubernetes-types": {
@@ -1151,18 +1194,18 @@
 			}
 		},
 		"node_modules/msgpackr": {
-			"version": "1.11.12",
-			"resolved": "https://registry.npmjs.org/msgpackr/-/msgpackr-1.11.12.tgz",
-			"integrity": "sha512-RBdJ1Un7yGlXWajrkxcSa93nvQ0w4zBf60c0yYv7YtBelP8H2FA7XsfBbMHtXKXUMUxH7zV3Zuozh+kUQWhHvg==",
+			"version": "2.1.0",
+			"resolved": "https://registry.npmjs.org/msgpackr/-/msgpackr-2.1.0.tgz",
+			"integrity": "sha512-p/pBCVO63CsvvpkomUnNNag6+n38rULuDA6HHe70o2gtC8ODI52foF/4ko2qQcp6OiErJXTmrZeXmsGGHsIQNQ==",
 			"license": "MIT",
 			"optionalDependencies": {
-				"msgpackr-extract": "^3.0.2"
+				"msgpackr-extract": "^3.0.4"
 			}
 		},
 		"node_modules/msgpackr-extract": {
-			"version": "3.0.3",
-			"resolved": "https://registry.npmjs.org/msgpackr-extract/-/msgpackr-extract-3.0.3.tgz",
-			"integrity": "sha512-P0efT1C9jIdVRefqjzOQ9Xml57zpOXnIuS+csaB4MdZbTdmGDLo8XhzBG1N7aO11gKDDkJvBLULeFTo46wwreA==",
+			"version": "3.0.4",
+			"resolved": "https://registry.npmjs.org/msgpackr-extract/-/msgpackr-extract-3.0.4.tgz",
+			"integrity": "sha512-4kmO/MdyUIkLIvTPr8VHLil4AtoKIoniWPIEk5+CDy0xnWC84azhSFmuJ7PxZdsYtiP5kEeQsORAVIeMgxT+Hw==",
 			"hasInstallScript": true,
 			"license": "MIT",
 			"optional": true,
@@ -1173,18 +1216,18 @@
 				"download-msgpackr-prebuilds": "bin/download-prebuilds.js"
 			},
 			"optionalDependencies": {
-				"@msgpackr-extract/msgpackr-extract-darwin-arm64": "3.0.3",
-				"@msgpackr-extract/msgpackr-extract-darwin-x64": "3.0.3",
-				"@msgpackr-extract/msgpackr-extract-linux-arm": "3.0.3",
-				"@msgpackr-extract/msgpackr-extract-linux-arm64": "3.0.3",
-				"@msgpackr-extract/msgpackr-extract-linux-x64": "3.0.3",
-				"@msgpackr-extract/msgpackr-extract-win32-x64": "3.0.3"
+				"@msgpackr-extract/msgpackr-extract-darwin-arm64": "3.0.4",
+				"@msgpackr-extract/msgpackr-extract-darwin-x64": "3.0.4",
+				"@msgpackr-extract/msgpackr-extract-linux-arm": "3.0.4",
+				"@msgpackr-extract/msgpackr-extract-linux-arm64": "3.0.4",
+				"@msgpackr-extract/msgpackr-extract-linux-x64": "3.0.4",
+				"@msgpackr-extract/msgpackr-extract-win32-x64": "3.0.4"
 			}
 		},
 		"node_modules/multipasta": {
-			"version": "0.2.7",
-			"resolved": "https://registry.npmjs.org/multipasta/-/multipasta-0.2.7.tgz",
-			"integrity": "sha512-KPA58d68KgGil15oDqXjkUBEBYc00XvbPj5/X+dyzeo/lWm9Nc25pQRlf1D+gv4OpK7NM0J1odrbu9JNNGvynA==",
+			"version": "0.2.8",
+			"resolved": "https://registry.npmjs.org/multipasta/-/multipasta-0.2.8.tgz",
+			"integrity": "sha512-ZPWuMKyv0cSO29f7hozp+k6+crZbQijV8ipMvxNxRf2SwtYGTX1ZX89Kd20VV4H9Znonx+EQn+iy1wGQsJ+b+Q==",
 			"license": "MIT"
 		},
 		"node_modules/node-gyp-build-optional-packages": {
@@ -1203,9 +1246,9 @@
 			}
 		},
 		"node_modules/oxfmt": {
-			"version": "0.47.0",
-			"resolved": "https://registry.npmjs.org/oxfmt/-/oxfmt-0.47.0.tgz",
-			"integrity": "sha512-OFbkbzxKCpooQEnRmpTDnuwTX8KHXzZTQ4Df/hz85fpS67Pl+lxPEFvUtin56HIIS0B1k4X8oIzTXRZPufA2CA==",
+			"version": "0.56.0",
+			"resolved": "https://registry.npmjs.org/oxfmt/-/oxfmt-0.56.0.tgz",
+			"integrity": "sha512-9Dv0wV3zKiyvhjD7bRKaInKmHQ1sPx3RGOjQkGFJbbdQ16576yf8qhMSO9Q9cvHcs+1NpBsRTkuDDYFFPTJ6gw==",
 			"dev": true,
 			"license": "MIT",
 			"dependencies": {
@@ -1221,31 +1264,43 @@
 				"url": "https://github.com/sponsors/Boshen"
 			},
 			"optionalDependencies": {
-				"@oxfmt/binding-android-arm-eabi": "0.47.0",
-				"@oxfmt/binding-android-arm64": "0.47.0",
-				"@oxfmt/binding-darwin-arm64": "0.47.0",
-				"@oxfmt/binding-darwin-x64": "0.47.0",
-				"@oxfmt/binding-freebsd-x64": "0.47.0",
-				"@oxfmt/binding-linux-arm-gnueabihf": "0.47.0",
-				"@oxfmt/binding-linux-arm-musleabihf": "0.47.0",
-				"@oxfmt/binding-linux-arm64-gnu": "0.47.0",
-				"@oxfmt/binding-linux-arm64-musl": "0.47.0",
-				"@oxfmt/binding-linux-ppc64-gnu": "0.47.0",
-				"@oxfmt/binding-linux-riscv64-gnu": "0.47.0",
-				"@oxfmt/binding-linux-riscv64-musl": "0.47.0",
-				"@oxfmt/binding-linux-s390x-gnu": "0.47.0",
-				"@oxfmt/binding-linux-x64-gnu": "0.47.0",
-				"@oxfmt/binding-linux-x64-musl": "0.47.0",
-				"@oxfmt/binding-openharmony-arm64": "0.47.0",
-				"@oxfmt/binding-win32-arm64-msvc": "0.47.0",
-				"@oxfmt/binding-win32-ia32-msvc": "0.47.0",
-				"@oxfmt/binding-win32-x64-msvc": "0.47.0"
+				"@oxfmt/binding-android-arm-eabi": "0.56.0",
+				"@oxfmt/binding-android-arm64": "0.56.0",
+				"@oxfmt/binding-darwin-arm64": "0.56.0",
+				"@oxfmt/binding-darwin-x64": "0.56.0",
+				"@oxfmt/binding-freebsd-x64": "0.56.0",
+				"@oxfmt/binding-linux-arm-gnueabihf": "0.56.0",
+				"@oxfmt/binding-linux-arm-musleabihf": "0.56.0",
+				"@oxfmt/binding-linux-arm64-gnu": "0.56.0",
+				"@oxfmt/binding-linux-arm64-musl": "0.56.0",
+				"@oxfmt/binding-linux-ppc64-gnu": "0.56.0",
+				"@oxfmt/binding-linux-riscv64-gnu": "0.56.0",
+				"@oxfmt/binding-linux-riscv64-musl": "0.56.0",
+				"@oxfmt/binding-linux-s390x-gnu": "0.56.0",
+				"@oxfmt/binding-linux-x64-gnu": "0.56.0",
+				"@oxfmt/binding-linux-x64-musl": "0.56.0",
+				"@oxfmt/binding-openharmony-arm64": "0.56.0",
+				"@oxfmt/binding-win32-arm64-msvc": "0.56.0",
+				"@oxfmt/binding-win32-ia32-msvc": "0.56.0",
+				"@oxfmt/binding-win32-x64-msvc": "0.56.0"
+			},
+			"peerDependencies": {
+				"svelte": "^5.0.0",
+				"vite-plus": "*"
+			},
+			"peerDependenciesMeta": {
+				"svelte": {
+					"optional": true
+				},
+				"vite-plus": {
+					"optional": true
+				}
 			}
 		},
 		"node_modules/oxlint": {
-			"version": "1.62.0",
-			"resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.62.0.tgz",
-			"integrity": "sha512-1uFkg6HakjsGIpW9wNdeW4/2LOHW9MEkoWjZUTUfQtIHyLIZPYt00w3Sg+H3lH+206FgBPHBbW5dVE5l2ExECQ==",
+			"version": "1.71.0",
+			"resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.71.0.tgz",
+			"integrity": "sha512-U1m1X+C0vDj7DC1e13IoZULzEcPczE7UOMTs8VlZGHUEIUaSTZKo5qkPsQEfzpgnQ29Pea/w3Xntk62UCecxZw==",
 			"dev": true,
 			"license": "MIT",
 			"bin": {
@@ -1258,39 +1313,43 @@
 				"url": "https://github.com/sponsors/Boshen"
 			},
 			"optionalDependencies": {
-				"@oxlint/binding-android-arm-eabi": "1.62.0",
-				"@oxlint/binding-android-arm64": "1.62.0",
-				"@oxlint/binding-darwin-arm64": "1.62.0",
-				"@oxlint/binding-darwin-x64": "1.62.0",
-				"@oxlint/binding-freebsd-x64": "1.62.0",
-				"@oxlint/binding-linux-arm-gnueabihf": "1.62.0",
-				"@oxlint/binding-linux-arm-musleabihf": "1.62.0",
-				"@oxlint/binding-linux-arm64-gnu": "1.62.0",
-				"@oxlint/binding-linux-arm64-musl": "1.62.0",
-				"@oxlint/binding-linux-ppc64-gnu": "1.62.0",
-				"@oxlint/binding-linux-riscv64-gnu": "1.62.0",
-				"@oxlint/binding-linux-riscv64-musl": "1.62.0",
-				"@oxlint/binding-linux-s390x-gnu": "1.62.0",
-				"@oxlint/binding-linux-x64-gnu": "1.62.0",
-				"@oxlint/binding-linux-x64-musl": "1.62.0",
-				"@oxlint/binding-openharmony-arm64": "1.62.0",
-				"@oxlint/binding-win32-arm64-msvc": "1.62.0",
-				"@oxlint/binding-win32-ia32-msvc": "1.62.0",
-				"@oxlint/binding-win32-x64-msvc": "1.62.0"
+				"@oxlint/binding-android-arm-eabi": "1.71.0",
+				"@oxlint/binding-android-arm64": "1.71.0",
+				"@oxlint/binding-darwin-arm64": "1.71.0",
+				"@oxlint/binding-darwin-x64": "1.71.0",
+				"@oxlint/binding-freebsd-x64": "1.71.0",
+				"@oxlint/binding-linux-arm-gnueabihf": "1.71.0",
+				"@oxlint/binding-linux-arm-musleabihf": "1.71.0",
+				"@oxlint/binding-linux-arm64-gnu": "1.71.0",
+				"@oxlint/binding-linux-arm64-musl": "1.71.0",
+				"@oxlint/binding-linux-ppc64-gnu": "1.71.0",
+				"@oxlint/binding-linux-riscv64-gnu": "1.71.0",
+				"@oxlint/binding-linux-riscv64-musl": "1.71.0",
+				"@oxlint/binding-linux-s390x-gnu": "1.71.0",
+				"@oxlint/binding-linux-x64-gnu": "1.71.0",
+				"@oxlint/binding-linux-x64-musl": "1.71.0",
+				"@oxlint/binding-openharmony-arm64": "1.71.0",
+				"@oxlint/binding-win32-arm64-msvc": "1.71.0",
+				"@oxlint/binding-win32-ia32-msvc": "1.71.0",
+				"@oxlint/binding-win32-x64-msvc": "1.71.0"
 			},
 			"peerDependencies": {
-				"oxlint-tsgolint": ">=0.18.0"
+				"oxlint-tsgolint": ">=0.22.1",
+				"vite-plus": "*"
 			},
 			"peerDependenciesMeta": {
 				"oxlint-tsgolint": {
 					"optional": true
+				},
+				"vite-plus": {
+					"optional": true
 				}
 			}
 		},
 		"node_modules/pure-rand": {
-			"version": "8.4.0",
-			"resolved": "https://registry.npmjs.org/pure-rand/-/pure-rand-8.4.0.tgz",
-			"integrity": "sha512-IoM8YF/jY0hiugFo/wOWqfmarlE6J0wc6fDK1PhftMk7MGhVZl88sZimmqBBFomLOCSmcCCpsfj7wXASCpvK9A==",
+			"version": "8.4.2",
+			"resolved": "https://registry.npmjs.org/pure-rand/-/pure-rand-8.4.2.tgz",
+			"integrity": "sha512-vvuOGgcuPJAirlHvuQw1TrOiw7ptaIXXmIbNuiNOY6lNGJJH49PQ1Kj4nd783nPdQhQdicgOjVI2yI/9BD6/Ng==",
 			"funding": [
 				{
 					"type": "individual",
@@ -1304,9 +1363,9 @@
 			"license": "MIT"
 		},
 		"node_modules/react": {
-			"version": "19.2.5",
-			"resolved": "https://registry.npmjs.org/react/-/react-19.2.5.tgz",
-			"integrity": "sha512-llUJLzz1zTUBrskt2pwZgLq59AemifIftw4aB7JxOqf1HY2FDaGDxgwpAPVzHU1kdWabH7FauP4i1oEeer2WCA==",
+			"version": "19.2.7",
+			"resolved": "https://registry.npmjs.org/react/-/react-19.2.7.tgz",
+			"integrity": "sha512-HNe9WslTbXmFK8o8cmwgAeJFSBvt1bPdHCVKtaaV+WlAN36mpT4hcRpwbf3fY56ar2oIXzsBpOAiIRHAdY0OlQ==",
 			"license": "MIT",
 			"engines": {
 				"node": ">=0.10.0"
@@ -1324,9 +1383,9 @@
 			}
 		},
 		"node_modules/react-devtools-core/node_modules/ws": {
-			"version": "7.5.10",
-			"resolved": "https://registry.npmjs.org/ws/-/ws-7.5.10.tgz",
-			"integrity": "sha512-+dbF1tHwZpXcbOJdVOkzLDxZP1ailvSxM6ZweXTegylPny803bFhA+vqBYw4s31NSAk4S2Qz+AKXK9a4wkdjcQ==",
+			"version": "7.5.13",
+			"resolved": "https://registry.npmjs.org/ws/-/ws-7.5.13.tgz",
+			"integrity": "sha512-rsKI6xDBFVf4r/x8XyChGK04QR/XHroxs/jUcoWvtEZM8TPU/X/uIY9B1CsSzYws9ZJb/6bbBu7dPhFW00CAoA==",
 			"license": "MIT",
 			"peer": true,
 			"engines": {
@@ -1346,26 +1405,20 @@
 			}
 		},
 		"node_modules/react-reconciler": {
-			"version": "0.32.0",
-			"resolved": "https://registry.npmjs.org/react-reconciler/-/react-reconciler-0.32.0.tgz",
-			"integrity": "sha512-2NPMOzgTlG0ZWdIf3qG+dcbLSoAc/uLfOwckc3ofy5sSK0pLJqnQLpUFxvGcN2rlXSjnVtGeeFLNimCQEj5gOQ==",
+			"version": "0.33.0",
+			"resolved": "https://registry.npmjs.org/react-reconciler/-/react-reconciler-0.33.0.tgz",
+			"integrity": "sha512-KetWRytFv1epdpJc3J4G75I4WrplZE5jOL7Yq0p34+OVOKF4Se7WrdIdVC45XsSSmUTlht2FM/fM1FZb1mfQeA==",
 			"license": "MIT",
 			"dependencies": {
-				"scheduler": "^0.26.0"
+				"scheduler": "^0.27.0"
 			},
 			"engines": {
 				"node": ">=0.10.0"
 			},
 			"peerDependencies": {
-				"react": "^19.1.0"
+				"react": "^19.2.0"
 			}
 		},
-		"node_modules/react-reconciler/node_modules/scheduler": {
-			"version": "0.26.0",
-			"resolved": "https://registry.npmjs.org/scheduler/-/scheduler-0.26.0.tgz",
-			"integrity": "sha512-NlHwttCI/l5gCPR3D1nNXtWABUmBwvZpEQiD4IXSbIDq8BzLIK/7Ir5gTFSGZDUu37K5cMNp0hFtzO38sC7gWA==",
-			"license": "MIT"
-		},
 		"node_modules/scheduler": {
 			"version": "0.27.0",
 			"resolved": "https://registry.npmjs.org/scheduler/-/scheduler-0.27.0.tgz",
@@ -1373,9 +1426,9 @@
 			"license": "MIT"
 		},
 		"node_modules/shell-quote": {
-			"version": "1.8.3",
-			"resolved": "https://registry.npmjs.org/shell-quote/-/shell-quote-1.8.3.tgz",
-			"integrity": "sha512-ObmnIF4hXNg1BqhnHmgbDETF8dLPCggZWBjkQfhZpbszZnYur5DUljTcCHii5LC3J5E0yeO/1LIMyH+UvHQgyw==",
+			"version": "1.10.0",
+			"resolved": "https://registry.npmjs.org/shell-quote/-/shell-quote-1.10.0.tgz",
+			"integrity": "sha512-w1aiOKwKuRgtwAReIIj89puqg+I7GvX4IbLrvmhXbzQsj1+Zwi4VO3+fa6ZF91TWSjIxoEkKnMeHcLEODK5ZXA==",
 			"license": "MIT",
 			"peer": true,
 			"engines": {
@@ -1428,18 +1481,18 @@
 			}
 		},
 		"node_modules/toml": {
-			"version": "4.1.1",
-			"resolved": "https://registry.npmjs.org/toml/-/toml-4.1.1.tgz",
-			"integrity": "sha512-EBJnVBr3dTXdA89WVFoAIPUqkBjxPMwRqsfuo1r240tKFHXv3zgca4+NJib/h6TyvGF7vOawz0jGuryJCdNHrw==",
+			"version": "4.3.0",
+			"resolved": "https://registry.npmjs.org/toml/-/toml-4.3.0.tgz",
+			"integrity": "sha512-lVb8X9BsPVuH0M4BKeS91tXAmJvCjQ5UIyAbQFaxkKGyUFK2RPkhwaFSQH8vbpl1d23eu/IBH+dwVMHWaq9A5A==",
 			"license": "MIT",
 			"engines": {
 				"node": ">=20"
 			}
 		},
 		"node_modules/typescript": {
-			"version": "6.0.2",
-			"resolved": "https://registry.npmjs.org/typescript/-/typescript-6.0.2.tgz",
-			"integrity": "sha512-bGdAIrZ0wiGDo5l8c++HWtbaNCWTS4UTv7RaTH/ThVIgjkveJt83m74bBHMJkuCbslY8ixgLBVZJIOiQlQTjfQ==",
+			"version": "6.0.3",
+			"resolved": "https://registry.npmjs.org/typescript/-/typescript-6.0.3.tgz",
+			"integrity": "sha512-y2TvuxSZPDyQakkFRPZHKFm+KKVqIisdg9/CZwm9ftvKXLP8NRWj38/ODjNbr43SsoXqNuAisEf1GdCxqWcdBw==",
 			"dev": true,
 			"license": "Apache-2.0",
 			"bin": {
@@ -1451,16 +1504,16 @@
 			}
 		},
 		"node_modules/undici-types": {
-			"version": "7.24.6",
-			"resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.24.6.tgz",
-			"integrity": "sha512-WRNW+sJgj5OBN4/0JpHFqtqzhpbnV0GuB+OozA9gCL7a993SmU+1JBZCzLNxYsbMfIeDL+lTsphD5jN5N+n0zg==",
+			"version": "8.9.0",
+			"resolved": "https://registry.npmjs.org/undici-types/-/undici-types-8.9.0.tgz",
+			"integrity": "sha512-KTDyRTYX8sWmKXAikPHHSyc63CRPETMctyjKFupcC6OBLXT3xsN0e9aF7m+mIXutFWpUXuedtowG7iLOzp0kQg==",
 			"dev": true,
 			"license": "MIT"
 		},
 		"node_modules/uuid": {
-			"version": "13.0.2",
-			"resolved": "https://registry.npmjs.org/uuid/-/uuid-13.0.2.tgz",
-			"integrity": "sha512-vzi9uRZ926x4XV73S/4qQaTwPXM2JBj6/6lI/byHH1jOpCzb0zDbfytgA9LcN/hzb2l7WQSQnxITOVx5un/wGw==",
+			"version": "14.0.2",
+			"resolved": "https://registry.npmjs.org/uuid/-/uuid-14.0.2.tgz",
+			"integrity": "sha512-xZe/16rV4aa+HGSOCiY2YeLT1OybRLrrkL/Rqaq7p7GMVXjFh+6wN4oMYgjFmnSnhY8t6Xpdl2l9qmnHYuMHwQ==",
 			"funding": [
 				"https://github.com/sponsors/broofa",
 				"https://github.com/sponsors/ctavan"
@@ -1486,9 +1539,9 @@
 			}
 		},
 		"node_modules/ws": {
-			"version": "8.20.1",
-			"resolved": "https://registry.npmjs.org/ws/-/ws-8.20.1.tgz",
-			"integrity": "sha512-It4dO0K5v//JtTXuPkfEOaI3uUN87iYPnqo/ZzqCoG3g8uhA66QUMs/SrM0YK7/NAu+r4LMh/9dq2A7k+rHs+w==",
+			"version": "8.21.3",
+			"resolved": "https://registry.npmjs.org/ws/-/ws-8.21.3.tgz",
+			"integrity": "sha512-201TZ/kPWxoPr/OKWjquZR1SWKXcvxdH+e1xrx89b3YbmzLMFCLfnaG1HFIgWzJOEWZ7MvpK++odZufgYR50Rw==",
 			"license": "MIT",
 			"peer": true,
 			"engines": {
@@ -1522,12 +1575,6 @@
 				"url": "https://github.com/sponsors/eemeli"
 			}
 		},
-		"node_modules/yoga-layout": {
-			"version": "3.2.1",
-			"resolved": "https://registry.npmjs.org/yoga-layout/-/yoga-layout-3.2.1.tgz",
-			"integrity": "sha512-0LPOt3AxKqMdFBZA3HBAt/t/8vIKq7VaQYbuA8WxCgung+p9TVyKRYdpvCb80HcdTN2NkbIKbhNwKUfm3tQywQ==",
-			"license": "MIT"
-		},
 		"packages/keymap": {
 			"name": "@ghui/keymap",
 			"version": "0.0.0",
diff --git a/pkgs/by-name/gh/ghui/package.nix b/pkgs/by-name/gh/ghui/package.nix
index 418b8253b7a6..5e813e973058 100644
--- a/pkgs/by-name/gh/ghui/package.nix
+++ b/pkgs/by-name/gh/ghui/package.nix
@@ -12,7 +12,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghui";
-  version = "0.4.6";
+  version = "0.9.1";
 
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildNpmPackage (finalAttrs: {
     owner = "kitlangton";
     repo = "ghui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jMi2Pc2VTpj0cZ2zXqtunG0FxcglCNEt9WzWnwxq+Js=";
+    hash = "sha256-K051E6+da+JZs16Kna6/Xnwhkk5b6alpC3AT/4kq4pY=";
   };
 
   # Upstream ghui is a Bun project and ships only `bun.lock`. We vendor an
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-JxyG7qMJS7zchxLIxYCmsFajUVW4fONnqgeq2iKlt4A=";
+  npmDepsHash = "sha256-Kx5i9bI7TlzKS00dHeZ8Rlf9mfEttJ64uzo/O04VlPE=";
   npmDepsFetcherVersion = 2;
 
   nativeBuildInputs = [ bun ];
