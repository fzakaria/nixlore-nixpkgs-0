From: "erichgoldman" <erichgoldman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLauncher: networking is completely broken
Date: Fri, 06 Nov 2026 03:09:31 +0000
Message-ID: <536972.c6675802598@nixpkgs.nixlore.dev>
In-Reply-To: <536972@nixpkgs.nixlore.dev>
References: <536972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536972#issuecomment-6675802598
X-GitHub-Login: erichgoldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I arrived at a similar problem. In my research, I came across the same root cause that the user-agent needed to have the exact hash. My initial thought was to patch the `jar` so it sends the expected hash. Using the expected binary as described above seems like the better path if you are okay with not building from source, but I thought I would post my solution here in case it was of interest to anyone else.

I created a new package: `default.nix`

```nix
{ lib, atlauncher }:

# This header belongs to one verified upstream release. Reverify on upgrades.
assert lib.assertMsg (atlauncher.version == "3.4.40.2")
  "ATLauncher API User-Agent patch: verify the official release header for the new version";
atlauncher.overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ [ ./official-api-user-agent.patch ];
})
```

and the patch: `/data/0-nix-configs/pkgs/atlauncher/official-api-user-agent.patch`

```nix
--- a/src/main/java/com/atlauncher/Network.java
+++ b/src/main/java/com/atlauncher/Network.java
@@ -67,5 +67,5 @@
     public static final String API_USER_AGENT = String.format(
             "%s/%s [%s/%s] (+%s)", Constants.LAUNCHER_NAME, Constants.VERSION.toStringForLogging(),
-            Constants.VERSION.getSha1Revision(),
-            OS.getInstallMethod().toString(),
+            "07c5241a121f950aaa0c40172ce819afaba05f18",
+            "LINUX_JAR",
             Constants.LAUNCHER_WEBSITE);

```

I then call this package instead of the original `atlauncher` (adjust your path to fit your configurations layout)

```nix
  home.packages = with pkgs; [
    (pkgs.callPackage ../../pkgs/atlauncher { })
  ];
```

I understand the initial intent of why you might use the hash for some type of check, but it is open source and you can just patch like this. I am not sure the protection mechanism or other purpose (version tracking?). Different build environments could lead to slight differences in the `jar` hash.

For me this was quick and easy while leveraging the existing package.
