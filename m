From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustPlatform.fetchCargoVendor: set custom User-Agent in v2
Date: Sun, 26 Apr 2026 01:44:50 +0000
Message-ID: <513551.patch.0fb82de3fbc3@nixpkgs.nixlore.dev>
In-Reply-To: <513551@nixpkgs.nixlore.dev>
References: <513551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513551/commits/0fb82de3fbc378e21d67a8657f8afe3aae8dae16
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8209ba2bc62783d05f197e66958853fd9ecab027)
---
 pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
index eed3675f3186..1939bebf8316 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
@@ -39,6 +39,7 @@ def create_http_session() -> requests.Session:
         status_forcelist=[500, 502, 503, 504]
     )
     session = requests.Session()
+    session.headers["User-Agent"] = "nixpkgs-fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)"
     session.mount('http://', HTTPAdapter(max_retries=retries))
     session.mount('https://', HTTPAdapter(max_retries=retries))
     return session
