From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia: 5.0.1 -> 5.1.0
Date: Wed, 16 Sep 2026 07:21:55 +0000
Message-ID: <561944.c5693604397@nixpkgs.nixlore.dev>
In-Reply-To: <561944@nixpkgs.nixlore.dev>
References: <561944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561944#issuecomment-5693604397
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyrox0 This combination of noctalia v5.1.0 and noctalia-greeter v1.5.0 allows for automatic sync of noctalia settings to the greeter via:

```nix
services.displayManager.noctalia-greeter.passwordless-sync-users = [ "alice" ];
```

As documented here: https://docs.noctalia.dev/greeter/sync/?section=nixos#nixos

See also the suggested polkit rule:

```nixos
security.polkit = {
  enable = true;
  extraConfig = ''
    polkit.addRule(function(action, subject) {
      var allowedUsers = ["alice"];

      if (action.id == "org.noctalia.greeter.sync-appearance" &&
          action.lookup("program") == "${pkgs.noctalia-greeter}/bin/noctalia-greeter-apply-appearance" &&
          action.lookup("user") == "root" &&
          subject.local && subject.active &&
          allowedUsers.indexOf(subject.user) >= 0) {
        return polkit.Result.YES;
      }
    });
  '';
};
```

Would it be possible to port this option to nixos as well?
