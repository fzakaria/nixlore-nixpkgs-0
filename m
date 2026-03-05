From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.oref_alert: 4.1.1 -> 5.2.0
Date: Thu, 05 Mar 2026 16:31:41 +0000
Message-ID: <495208.rc2891100420@nixpkgs.nixlore.dev>
In-Reply-To: <495208.rc2869660134@nixpkgs.nixlore.dev>
References: <495208@nixpkgs.nixlore.dev> <495208.rc2869660134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495208#discussion_r2891100420
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
> @@ -6,22 +6,32 @@
> [...]
> -    hash = "sha256-nWp8cG0lFYUEO11lcZGkqx5QvOSfSVnqIqpHA8YAN30=";
> +    hash = "sha256-Az2pZriKPXgLK1QarwycWUEn5VBufUQdYomYlpStOrY=";
>    };
>  
> +  # This package uses the `if TYPE_CHECKING:` pattern in the test code to avoid
> +  # expensive imports (see https://docs.python.org/3/library/typing.html#typing.TYPE_CHECKING for more info on this pattern).
> +  # In Python 3.13, this makes tests fail with errors like "NameError: name 'AiohttpClientMocker' is not defined" error.
> +  # However, Python 3.14 introduces lazy annotations (see https://peps.python.org/pep-0563/), which should fix this problem.

I now pushed a change to use the `import` approach. Unfortunately, it wasn't completely trivial, I had to make sure that the `import` line isn't already in the file (otherwise Python would complain and fail).
