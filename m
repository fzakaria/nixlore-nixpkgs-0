From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Mon, 09 Mar 2026 03:07:14 +0000
Message-ID: <483135.c4020790579@nixpkgs.nixlore.dev>
In-Reply-To: <483135@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135#issuecomment-4020790579
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about `tokenCredentialFile`?

For mutual exclusivity:
```nix
assertions = [
  {
    assertion = !(instance.tokenFile != null && instance.tokenCredentialFile != null);
    message = ''
      services.gitea-actions-runner.instances.${name}: `tokenFile` and
      `tokenCredentialFile` are mutually exclusive.
    '';
  }
];
```
Also, it would be good to add an `example` to the existing `tokenFile` option (e.g. showing the `TOKEN=<token>` format) so the difference between the two is immediately obvious from the docs.
