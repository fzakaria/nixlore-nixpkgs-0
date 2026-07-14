From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speedtest-tracker: scheduled tests are not shown in UI
Date: Tue, 14 Jul 2026 08:51:03 +0000
Message-ID: <528418.c4967122843@nixpkgs.nixlore.dev>
In-Reply-To: <528418@nixpkgs.nixlore.dev>
References: <528418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528418#issuecomment-4967122843
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the one thing I notice is that you aren't setting `SPEEDTEST_SCHEDULE` in your config?

Maybe try a simpler config an see if the issue persists?

```nix
services.speedtest-tracker = {
    enable = true;
    enableNginx = true;
    settings = {
      APP_KEY_FILE = toString (
        pkgs.writeText "app-key" "base64:QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUE="
      );
      SPEEDTEST_SCHEDULE = "7 * * * *";
    };
  };
```
