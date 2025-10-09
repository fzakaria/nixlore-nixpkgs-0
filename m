From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/local-content-share: init module
Date: Thu, 09 Oct 2025 03:28:43 +0000
Message-ID: <426887.rc2415475478@nixpkgs.nixlore.dev>
In-Reply-To: <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
References: <426887@nixpkgs.nixlore.dev> <426887.patch.57e3a806bf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426887#discussion_r2415475478
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/local-content-share.nix b/nixos/modules/services/misc/local-content-share.nix
> @@ -0,0 +1,51 @@
> [...]
> +      description = "Local-Content-Share";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;
> +        StateDirectory = "local-content-share";

Looking at https://github.com/Tanq16/local-content-share/blob/7b116a9338b5050f13908731ce90de7bfe6e8702/main.go#L806 and https://github.com/Tanq16/local-content-share/blob/7b116a9338b5050f13908731ce90de7bfe6e8702/main.go#L571, the upstream code seems to be very keen on making files readable for all users. Would it be reasonable to mark the state directory as `700` to protect the contents of the application a bit more?

```suggestion
        StateDirectory = "local-content-share";
        StateDirectoryMode = "0700";
```
