From: "oldshensheep" <oldshensheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ab-download-manager: init at 1.8.7
Date: Mon, 01 Jun 2026 04:49:25 +0000
Message-ID: <510871.c4589637667@nixpkgs.nixlore.dev>
In-Reply-To: <510871@nixpkgs.nixlore.dev>
References: <510871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510871#issuecomment-4589637667
X-GitHub-Login: oldshensheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on Linux, but it's missing some deps:
```diff
@@ -2228,8 +2226,8 @@
    "module": "sha256-wbynPHgqR90k5ErDw349/8eaS7nflUcalJaNeZgNJdc=",
    "pom": "sha256-5eCgA0ArMtQY3IY49E2iDCHxzKUyzuBTvVZbljPj1/c="
   },
-  "repo.maven.apache.org/maven2/org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.10.1": {
-   "pom": "sha256-ZV5ONoq0FegFAkkCOlC4NAkDGjZLFEKmHlzMok2qBOo="
+  "repo.maven.apache.org/maven2/org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.10.1": {
+   "pom": "sha256-bjLjyd7muCPLODtVsyG4HnleEdXeoNzR8lJxYX/FKEs="
   },
   "repo.maven.apache.org/maven2/org/jetbrains/compose/desktop#desktop-jvm/1.10.1": {
    "jar": "sha256-/bY95Mm9xlcMU1XusPAT1GNe/9pCkHwtCErMd+CNT4o=",
@@ -2692,9 +2690,9 @@
    "jar": "sha256-ngIyPF96yCFAg8wsG5gUbgE57VJ5KDE7e406DVelTjk=",
    "pom": "sha256-TKP4PUYbUb0ixr9ZD7gQnPIl5my7YmLfcQ24B75brF4="
   },
-  "repo.maven.apache.org/maven2/org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.9.37.4": {
-   "jar": "sha256-XU1HVVMT04fXQuUiWz+dr/z/1hy5w/HbVvwQljz0KAs=",
-   "pom": "sha256-bLT36zd5Nd/bpfB3gCkYuXTj1Sk5QPjJLSMPNj/IdTM="
+  "repo.maven.apache.org/maven2/org/jetbrains/skiko#skiko-awt-runtime-linux-x64/0.9.37.4": {
+   "jar": "sha256-7Hlt8TXZgLuxdA54n+hmioGE3yQ+TRw5mXdQMDx28Ts=",
+   "pom": "sha256-OdTTs4n7AZEljgICt7DeawkhBQm81haLJ3Slsk8u1qI="
   },
   "repo.maven.apache.org/maven2/org/jetbrains/skiko#skiko-awt/0.9.37.4": {
    "jar": "sha256-noWa65gmI/qxVrpmcceCVff14bczNPPeeTJED+1kVd8=",
```
I also removed this since it keeps changing for me:
```json
  "api.github": {
   "com/rate_limit": "sha256-k0/l11GV7PwgK2/vNp2TCUvoda/e/nysVNq8n1WTQ0E="
  },
```
After the fix, the application worked perfectly.
