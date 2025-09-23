From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Tue, 23 Sep 2025 23:03:49 +0000
Message-ID: <444295.r3259645682@nixpkgs.nixlore.dev>
In-Reply-To: <444295@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#pullrequestreview-3259645682
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a very badly packaged program (on the upstream side).

I made the following changes to make it work:
```patch
diff --git a/pyproject.toml b/pyproject.toml
index 9051095..bd8b72b 100644
--- a/pyproject.toml
+++ b/pyproject.toml
@@ -51,6 +51,9 @@ dependencies = [
 [tool.setuptools]
 package-data = {"sample" = ["*.dat"]}

+[project.scripts]
+typr = "typr.main:main"
+
 [build-system]
 requires = ["setuptools>=43.0.0", "wheel"]
 build-backend = "setuptools.build_meta"
diff --git a/src/WordLists/Loki_Word_List_EN.txt b/src/typr/WordLists/Loki_Word_List_EN.txt
similarity index 100%
rename from src/WordLists/Loki_Word_List_EN.txt
rename to src/typr/WordLists/Loki_Word_List_EN.txt
diff --git a/src/WordLists/Master_EN_Word_List.txt b/src/typr/WordLists/Master_EN_Word_List.txt
similarity index 100%
rename from src/WordLists/Master_EN_Word_List.txt
rename to src/typr/WordLists/Master_EN_Word_List.txt
diff --git a/src/__init__.py b/src/typr/__init__.py
similarity index 100%
rename from src/__init__.py
rename to src/typr/__init__.py
diff --git a/src/main.py b/src/typr/main.py
similarity index 100%
rename from src/main.py
rename to src/typr/main.py
```
