From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm should use systemd-userdbd
Date: Fri, 19 Dec 2025 20:30:32 +0000
Message-ID: <458058.c3676500020@nixpkgs.nixlore.dev>
In-Reply-To: <458058@nixpkgs.nixlore.dev>
References: <458058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458058#issuecomment-3676500020
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is responsible for `gdm-greeter` running user services, can that be avoided somehow?

```nix
systemd.user.services.sleep = {
  wantedBy = [ "graphical-session.target" ];
  serviceConfig = {
    Type = "simple";
    ExecStart = "${pkgs.coreutils}/bin/sleep 1000";
  };
};
```

Start a gnome machine with the above config, when you get to the display manager, go into a tty and check `ps aux | grep sleep`. On GNOME 49 there's a sleep process owned by `gdm-greeter`, while previously there was no process created. 

(If this issue is unrelated, then definitely something else from https://github.com/NixOS/nixpkgs/pull/440720 causes it.)
