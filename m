From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Tue, 07 Apr 2026 13:45:56 +0000
Message-ID: <505505.c4199431814@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4199431814
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn Cool! I just implemented the following check in https://github.com/favonia/cloudflare-ddns/pull/1204. However, I am not going to release a new version just for this. Perhaps we could wait until 1.17.0 is released?

```go
	// Some setups, including NixOS modules, pass an environment file as the token file.
	if fromFile {
		switch {
		case strings.HasPrefix(token, "CLOUDFLARE_API_TOKEN="):
			ppfmt.Noticef(pp.EmojiUserError,
				`The token file appears to be an environment file with "CLOUDFLARE_API_TOKEN=..."; `+
					`the file should contain only the token itself`)
			return false
		case strings.HasPrefix(token, "CF_API_TOKEN="):
			ppfmt.Noticef(pp.EmojiUserError,
				`The token file appears to be an environment file with "CF_API_TOKEN=..."; `+
					`the file should contain only the token itself`)
			return false
		}
	}
```
