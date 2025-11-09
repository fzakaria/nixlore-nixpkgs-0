From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Sun, 09 Nov 2025 21:33:20 +0000
Message-ID: <460098.c3508856933@nixpkgs.nixlore.dev>
In-Reply-To: <460098@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#issuecomment-3508856933
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I see there are many small issues with this package, regarding this error it can be solved by adding this to the MakeWrapper:
`--prefix PATH : ${jdk8}/bin`
