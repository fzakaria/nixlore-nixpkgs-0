From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 15:44:55 +0000
Message-ID: <435930.rc2304416267@nixpkgs.nixlore.dev>
In-Reply-To: <435930.patch.49548431d7d7@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.patch.49548431d7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304416267
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/tests.nix b/pkgs/build-support/fetchnextcloudapp/tests.nix
> @@ -0,0 +1,22 @@
> [...]
> +  });
> +  simple-sha256 = testers.invalidateFetcherByDrvHash (fetchNextcloudApp {
> +    appName = "phonetrack";
> +    appVersion = "0.8.2";
> +    license = "agpl3Plus";
> +    sha256 = "7c4252186e0ff8e0b97fc3d30131eeadd51bd2f9cc6aa321eb0c1c541f9572c0";
> +    url = "https://github.com/julien-nc/phonetrack/releases/download/v0.8.2/phonetrack-0.8.2.tar.gz";
> +  });

`invalidateFetcherByDrvHash` takes in the argument which will be passed to the build helper.

```suggestion
  simple-sha512 = testers.invalidateFetcherByDrvHash fetchNextcloudApp {
    appName = "phonetrack";
    appVersion = "0.8.2";
    license = "agpl3Plus";
    sha512 = "f67902d1b48def9a244383a39d7bec95bb4215054963a9751f99dae9bd2f2740c02d2ef97b3b76d69a36fa95f8a9374dd049440b195f4dad2f0c4bca645de228";
    url = "https://github.com/julien-nc/phonetrack/releases/download/v0.8.2/phonetrack-0.8.2.tar.gz";
  };
  simple-sha256 = testers.invalidateFetcherByDrvHash fetchNextcloudApp {
    appName = "phonetrack";
    appVersion = "0.8.2";
    license = "agpl3Plus";
    sha256 = "7c4252186e0ff8e0b97fc3d30131eeadd51bd2f9cc6aa321eb0c1c541f9572c0";
    url = "https://github.com/julien-nc/phonetrack/releases/download/v0.8.2/phonetrack-0.8.2.tar.gz";
  };
```
