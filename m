From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: deprecate start(allow_reboot) for start_and_allow_reboot()
Date: Tue, 06 Oct 2026 16:50:46 +0000
Message-ID: <567558.rc4198084590@nixpkgs.nixlore.dev>
In-Reply-To: <567558.patch.eef4455bd6f1@nixpkgs.nixlore.dev>
References: <567558@nixpkgs.nixlore.dev> <567558.patch.eef4455bd6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567558#discussion_r4198084590
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1351,11 +1349,25 @@ def send_console(self, chars: str) -> None:
> [...]
> +        # should be already the case because the doc-gen does not see args of functions
> +        # which are only defined on overriding methods but not defined on their base
> +        if allow_reboot is not None:
> +            # see https://github.com/NixOS/nixpkgs/issues/554658#issuecomment-5456079171
> +            warnings.warn(
> +                "start(): The 'allow_reboot' argument is deprecated. "
> +                "Use 'start_and_allow_reboot()' instead.",
> +                DeprecationWarning,

DeprecationWarning has weird semantics and isn't generally shown in Python. I'd suggest to just leave out this argument.
