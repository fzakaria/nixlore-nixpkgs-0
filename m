From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apl387: init at 0-unstable-2025-12-13
Date: Sat, 07 Mar 2026 16:01:07 +0000
Message-ID: <475296.rc2899941049@nixpkgs.nixlore.dev>
In-Reply-To: <475296.patch.6e61c8b195b9@nixpkgs.nixlore.dev>
References: <475296@nixpkgs.nixlore.dev> <475296.patch.6e61c8b195b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475296#discussion_r2899941049
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apl387/package.nix b/pkgs/by-name/ap/apl387/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "dyalog";
> +    repo = "APL387";
> +    rev = "60ff47a728ee043f878dc2ed801d53e29fcebe9d";
> +    hash = "sha256-VyO+7PUYcmmhbFVAW37yvWQLUpt0K/ihA/JGmbt+4Uk=";
> +  };
> +

You need to add the following:
```suggestion

  outputs = [ "out" "webfont" ];

```
then building `apl387.webfont` gives you the following tree
```
result-webfont
└── share
    └── fonts
        ├── woff
        │   ├── APL387-cv01.woff
        │   ├── APL387-ss01-cv01.woff
        │   ├── APL387-ss01-ss02-cv01.woff
        │   ├── APL387-ss01-ss02.woff
        │   ├── APL387-ss01.woff
        │   ├── APL387-ss02-cv01.woff
        │   ├── APL387-ss02.woff
        │   └── APL387.woff
        └── woff2
            ├── APL387-cv01.woff2
            ├── APL387-ss01-cv01.woff2
            ├── APL387-ss01-ss02-cv01.woff2
            ├── APL387-ss01-ss02.woff2
            ├── APL387-ss01.woff2
            ├── APL387-ss02-cv01.woff2
            ├── APL387-ss02.woff2
            └── APL387.woff2
```
