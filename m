From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sabnzbd: add secretValues option
Date: Sat, 04 Jul 2026 17:20:10 +0000
Message-ID: <538189.c4883205455@nixpkgs.nixlore.dev>
In-Reply-To: <538189@nixpkgs.nixlore.dev>
References: <538189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538189#issuecomment-4883205455
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From an ergonomics perspective, I think it would be even better to have a direct mapping of config keys to paths (i.e secrets.misc.api_key = "/run/secrets/sabnzbd-api-key";

Yes, that's something that can be suggested upstream, like grafana `$__file{/path/to/file}`: https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#file-provider.

(I'm not sure if I want to try adding this feature in this module as is now, because that prevents using non-file settings, and I'm not sure if the current implementation is good enough -- think of what happens if the INI file has different sections with same (sub)key, how will replace-secret differentiate between the different keys?)
