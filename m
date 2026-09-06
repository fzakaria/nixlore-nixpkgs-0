From: "cedhuf" <cedhuf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.crowdsec: Cannot enable local api
Date: Sun, 06 Sep 2026 08:47:13 +0000
Message-ID: <459224.c5558126127@nixpkgs.nixlore.dev>
In-Reply-To: <459224@nixpkgs.nixlore.dev>
References: <459224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459224#issuecomment-5558126127
X-GitHub-Login: cedhuf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again,
Thanks, it is working like a charm. I did encounter some issues though, take me some time to catch. I get to use Claude's help. Here I copy you the outbound, take it for what it is, but it managed to make it work and it may be useful for you (but can certainly be specific on my side) : 

>[!note]
>1. hub_dir moves from state/hub to data/hub without migrating the /etc/crowdsec symlinks. An upgraded install loads 0 parsers and 0 scenarios, silently, while LAPI still reports healthy.
>2. crowdsec-firewall-bouncer-register sets ReadWritePaths on /var/lib/crowdsec-firewall-bouncer-register but nothing creates it, so it dies at 226/NAMESPACE. StateDirectory is not a fix: with DynamicUser plus User it turns /var/lib/crowdsec into a nobody-owned symlink and breaks crowdsec-setup. A tmpfiles rule works.
>3. The lapi/capi credentialsFile compat shims abort evaluation with "cannot find attribute".
>4. online_client.credentials_path outside data_dir registers to CAPI, then fails the write on a read-only path.

Hope your PR will rapidly join the upstream, thanks a lot for your work.
Regards,
