From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron: incorrectly reports current time throughout app
Date: Tue, 08 Dec 2026 23:32:51 +0000
Message-ID: <597729.c7534720715@nixpkgs.nixlore.dev>
In-Reply-To: <597729@nixpkgs.nixlore.dev>
References: <597729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597729#issuecomment-7534720715
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Shell output:

```txt
               Local time: Tue 2026-12-08 19:30:32 AST
           Universal time: Tue 2026-12-08 23:30:32 UTC
                 RTC time: Tue 2026-12-08 23:30:31
                Time zone: America/Port_of_Spain (AST, -0400)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no
lrwxrwxrwx 1 root root 35 Dec  8 19:30 /etc/localtime -> /etc/zoneinfo/America/Port_of_Spain
TZ=
inactive
inactive
```

2. I don't have any of those services configured.

3. Console output:
```txt
'America/Anchorage'
```

...certainly wasn't expecting that.

For anyone else facing this issue as well, I'm using this as a quick fix:

```nix
      mainProgram = pkgs.todoist-electron.meta.mainProgram or "todoist";
      # Manually set todoist timezone with TZ variable, otherwise todoist is unable to display the proper time
      todoist-tz = pkgs.symlinkJoin {
        name = "todoist-electron-tz";
        paths = [pkgs.todoist-electron];
        nativeBuildInputs = [pkgs.makeWrapper];
        postBuild = ''
          rm $out/bin/${mainProgram}
          makeWrapper ${lib.getExe pkgs.todoist-electron} $out/bin/${mainProgram} \
            --set TZ ${config.time.timeZone}
        '';
      };
```

Thanks for taking the time to help! I really appreciate it.
