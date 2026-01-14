From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cgit: nixos-rebuild throwing error: expected a Boolean but found null: null
Date: Wed, 14 Jan 2026 14:12:45 +0000
Message-ID: <478320.c3749751408@nixpkgs.nixlore.dev>
In-Reply-To: <478320@nixpkgs.nixlore.dev>
References: <478320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478320#issuecomment-3749751408
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening this because it is technically an issue that needs fixing.
You've received an evaluation error when really an assertion should've printed:

```text
Misconfigured services.cgit.${vhost}: When gitHttpBackend.enable is true then gitHttpBackend.checkExportOkFiles must be set, see the documentation for the option for further information.
```

Continuing from https://github.com/NixOS/nixpkgs/pull/477185#issuecomment-3735504447 (@not-my-profile):

> Could we somehow avoid making the option type nullable and setting null as the default? The option is required, I think the nullability is confusing, see […].

When writing #477185 I wasn't sure whether `cfg.gitHttpBackend ? checkExportOkFiles` is valid for a required option, however I agree in principle (i.e. if the `?` check works then we could just switch over).
However I am confused as to why [the assertion preventing this](https://github.com/benaryorg/nixpkgs/blob/bf9ccd1a685070e5532191e34858e870d3543aa1/nixos/modules/services/networking/cgit.nix#L237-L241) isn't catching this here; shouldn't those eval before the rest of the code?
