From: "capsudo" <capsudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.3.73 -> 4.3.160
Date: Thu, 08 Oct 2026 22:29:30 +0000
Message-ID: <561494.rc4224800030@nixpkgs.nixlore.dev>
In-Reply-To: <561494.patch.d31e6e4ae6f6@nixpkgs.nixlore.dev>
References: <561494@nixpkgs.nixlore.dev> <561494.patch.d31e6e4ae6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561494#discussion_r4224800030
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix

Beeper internally sends its badge count update to `Beeper.desktop` but the nix packaged beeper uses `beepertexts.desktop`, thus the badge is not updated.

```suggestion
       install -Dm 644 ${appimageContents}/beepertexts.desktop $out/share/applications/Beeper.desktop
       substituteInPlace $out/share/applications/Beeper.desktop --replace-fail "AppRun" "beeper"
```

_Note: Badge count is the red little dot showing a number on a launcher icon, in the case of Beeper it is the number of unread threads. Those are visible in "app launchers" (not sure how they're called) such as dash-to-panel or dash-to-dock/xdock on GNOME_
