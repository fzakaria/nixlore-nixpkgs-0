From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zammad: add gpg option
Date: Tue, 20 Jan 2026 07:10:59 +0000
Message-ID: <478033.c3771368453@nixpkgs.nixlore.dev>
In-Reply-To: <478033@nixpkgs.nixlore.dev>
References: <478033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478033#issuecomment-3771368453
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dolphinau, thanks for your work on this. Are you sure this closes #478032 by successfully integrating gpg?

I didn't get it working last summer, just tried to again and found your issue and this PR. During my previous attempts I found [zammad leaking secrets into the logs](https://zammad.com/en/advisories/zaa-2025-07). I opened a now deleted issue here asking about the GPG integration in zammad, but f*cked up the disclosure (hence: now deleted).

I just had a look into my mails with the comments @NetaliDev left in the issue back then. She suggested it should just be a missing symlink to the state directory, which was not the case. `GPGHOME` is created under multiple temp dirs like `/var/lib/zammad/tmp/zammad-gnupg-keyring20260120-3165883-7af8qq`.

**But,** I currently run into problems starting the gpg-agent for the zammad user, thus this folder is empty. Just adding `pkgs.gnupg` to the systemd path like in this PR was not sufficient during my attempts.

If anyone got input about starting gpg-agent for a system user with NIxOS, this could bring us one step further.

---

Tbh, I consider migration zammad to the officially supported Debian, but that's another PIA since zammad doesn't like being migrated.
