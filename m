From: "ArcticNimbat" <ArcticNimbat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Mon, 10 Nov 2025 02:12:38 +0000
Message-ID: <460098.c3509144305@nixpkgs.nixlore.dev>
In-Reply-To: <460098@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#issuecomment-3509144305
X-GitHub-Login: ArcticNimbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for packaging this. Couple of things that pop out for me:
>
>     * Package name should be all lowercase and match the PR title.
>
>     * The contents are downloaded relative to the package location. (Setting line 54 to something like `$HOME/.local/share`  may fix it, but I'm not sure if that's the proper nix way.) _Might_ need something like [writableDirWrapper: init #361114](https://github.com/NixOS/nixpkgs/pull/361114)
>
>     * `meta.mainProgram` should be `openrsc`
>
>     * When launching any of the options, I get:
>
>
> ```
> java.io.IOException: Cannot run program "java" (in directory "/home/keenan/.cache/nixpkgs-review/pr-460098-1/.local/share/openrsc/extras/rsctimes"): error=2, No such file or directory
>         at java.lang.ProcessBuilder.start(ProcessBuilder.java:1048)
>         at java.lang.Runtime.exec(Runtime.java:593)
>         at launcher.Utils.CmdRunner.run(CmdRunner.java:27)
>         at java.lang.Thread.run(Thread.java:750)
> Caused by: java.io.IOException: error=2, No such file or directory
>         at java.lang.UNIXProcess.forkAndExec(Native Method)
>         at java.lang.UNIXProcess.<init>(UNIXProcess.java:247)
>         at java.lang.ProcessImpl.start(ProcessImpl.java:134)
>         at java.lang.ProcessBuilder.start(ProcessBuilder.java:1029)
>         ... 3 more
> ```
>
> cc @iedame

hello, I've fixed the issues you've specified, fixed the error, and also renamed the package to something more specific, the directory issue you mentioned isn't a concern because that isn't a java flag, that's a flag with the program, thank you so much for all your help
