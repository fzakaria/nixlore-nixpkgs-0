From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustPlatform.fetchCargoVendor: set custom User-Agent in v2
Date: Thu, 23 Apr 2026 10:03:52 +0000
Message-ID: <512735.patch.8209ba2bc627@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735/commits/8209ba2bc62783d05f197e66958853fd9ecab027
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
index 3bee7e150c8e..fbb359db7fa6 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
@@ -40,6 +40,7 @@ def create_http_session() -> requests.Session:
         status_forcelist=[500, 502, 503, 504]
     )
     session = requests.Session()
+    session.headers["User-Agent"] = "nixpkgs-fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)"
     session.mount('http://', HTTPAdapter(max_retries=retries))
     session.mount('https://', HTTPAdapter(max_retries=retries))
     return session
