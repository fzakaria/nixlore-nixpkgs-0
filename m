From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: wrong timezone
Date: Sat, 04 Apr 2026 22:42:31 +0000
Message-ID: <505374.c4187866276@nixpkgs.nixlore.dev>
In-Reply-To: <505374@nixpkgs.nixlore.dev>
References: <505374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505374#issuecomment-4187866276
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - what happens when you turn off automatic timezone? the help text says this:

```
 Enable `automatic-timezoned`, simple daemon for keeping the system
          timezone up-to-date based on the current location. It uses geoclue2 to
          determine the current location and systemd-timedated to actually set
          the timezone.

          To avoid silent overriding by the service, if you have explicitly set a
          timezone, either remove it or ensure that it is set with a lower priority
          than the default value using `lib.mkDefault` or `lib.mkOverride`. This is
          to make the choice deliberate. An error will be presented otherwise.
```

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/system/automatic-timezoned.nix

Maybe some setting is appearing 1 way in 1 place and differently in another, and per this comment, an error should've been thrown when applying the config (but wasn't). I couldn't repro by turning on `auto timezone` in the menus but I tend to avoid toggling GUI menus for things I have configs for.
