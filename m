From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: authelia
Date: Sat, 03 Jan 2026 17:27:27 +0000
Message-ID: <475965.c3707222255@nixpkgs.nixlore.dev>
In-Reply-To: <475965@nixpkgs.nixlore.dev>
References: <475965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475965#issuecomment-3707222255
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@snoweuph:

See the linked PR (#476201) that improves the example in the module, to help having a somewhat working starting point.

About `@jk` not being found by Github, some people use different IDs between nixpkgs and GitHub: for those, you need to check the [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) file.
In the case of `jk`, the GitHub handle is @06kellyjac.

About your proposed solution (`Please add all options clearly to the module, that are required to get the service running (mvp), and validate that they are set during build`):
- Adding checks in the module would complexify quite a lot the module (since there is a lot of options) and would not bring much as Authelia indicates quite clearly during startup what is wrong in the configuration (e.g. `- authentication_backend: you must ensure either the 'file' or 'ldap' authentication backend is configured`)
- Also, for services with a lot of options, it is my understanding that it is not advised to document all settings as options in the module, and instead refer to the official documentation which is sure to be up-to-date
