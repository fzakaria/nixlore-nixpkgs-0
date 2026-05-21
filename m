From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] maven: 3.9.12 -> 3.9.16
Date: Thu, 21 May 2026 14:19:18 +0000
Message-ID: <497416.c4509167991@nixpkgs.nixlore.dev>
In-Reply-To: <497416@nixpkgs.nixlore.dev>
References: <497416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497416#issuecomment-4509167991
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked briefly at the failed packages. Some things I observed:

- a ton of seemingly unrelated packages are being rebuild, because `igraph` (a C library for analysis of networks) depends on Apache FOP (an XML formatter) which is built with maven. igraph only requires FOP for building it's documentation but this dependency still has rippling effects, e.g. the python packages now have a transitive dependency to maven because of that.
- I tried to rebuild a random java package and selected `kotlin-interactive-shell`. This package builds fine on `master` branch, but fails on this branch with:

```
error: Cannot build '/nix/store/k08kzivpr2ffk13q56p27ckjb7n9grl5-kotlin-interactive-shell-0.5.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/kzxwxvdij0z802rwv1sddpa1ikw60ir8-kotlin-interactive-shell-0.5.2
       Last 25 log lines:
       > [INFO] Building Ki Shell 0.5.2-SNAPSHOT                                   [2/2]
       > [INFO]   from ki-shell/pom.xml
       > [INFO] --------------------------------[ jar ]---------------------------------
       > [WARNING] The POM for org.apache.maven.plugins:maven-resources-plugin:jar:3.4.0 is missing, no dependency information available
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Reactor Summary for Ki Shell :: parent 0.5.2-SNAPSHOT:
       > [INFO]
       > [INFO] Ki Shell :: parent ................................. SUCCESS [  0.275 s]
       > [INFO] Ki Shell ........................................... FAILURE [  0.003 s]
       > [INFO] ------------------------------------------------------------------------
       > [INFO] BUILD FAILURE
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Total time:  0.775 s
       > [INFO] Finished at: 2026-05-21T14:05:59Z
       > [INFO] ------------------------------------------------------------------------
       > [ERROR] Plugin org.apache.maven.plugins:maven-resources-plugin:3.4.0 or one of its dependencies could not be resolved:
       > [ERROR]       Cannot access central (https://repo.maven.apache.org/maven2) in offline mode and the artifact org.apache.maven.plugins:maven-resources-plugin:jar:3.4.0 has not been downloaded from it before.
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException
       >
```

This indicates to me that this update breaks something. Unfortunately I don't have capacity right now to dig into this.
