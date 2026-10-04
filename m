From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Sun, 04 Oct 2026 12:40:07 +0000
Message-ID: <494870.rc4177625300@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc4132919621@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc4132919621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r4177625300
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
> @@ -0,0 +1,259 @@
> [...]
> +                    of the kopia source identifier (`user@host:/path`) is
> +                    derived from this by default; override independently with
> +                    {option}`source.user`.
> +                  '';
> +                };
> +
> +                source = {
> +                  user = lib.mkOption {

I agree, I'd also like to see this merged soon, and we can address the user model in a future PR. Maybe we could leave a short TODO in the source so the issue doesn't get lost.

For passing secrets to services running as different users, while I was addressing a way to share the credentials (since a unix file has only one owner, and we would've to rely on groups or an ACL), I found that systemd offers `LoadCredential`. For example:

```nix
serviceConfig = {
  # Existing effective snapshot user.
  User = user;
  LoadCredential = [
    "repository-password:${backup.passwordFile}"
  ];
  # ...
};

script = ''
  set -euo pipefail
  export KOPIA_PASSWORD="$(cat "$CREDENTIALS_DIRECTORY/repository-password")"
  ${kopiaExe} snapshot create ${lib.escapeShellArg snapshot.path} ${extraArgs}
'';
```
Each service could load the same source secret this way. The original file could remain root-owned and root-only, and systemd would provide a private copy accessible to the service user, without requiring shared ownership or broader permissions on the original file.
That would cover passing the secrets to each user, while keeping separate Kopia connection files and state/cache/log directories. We can work out the details later.

Thanks again for working on the module, and all the best for the next months
