From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Fri, 09 Jan 2026 11:40:06 +0000
Message-ID: <477422.c3728559445@nixpkgs.nixlore.dev>
In-Reply-To: <477422@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#issuecomment-3728559445
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This solves [GHSA-62r4-hw23-cc8v](https://github.com/n8n-io/n8n/security/advisories/GHSA-62r4-hw23-cc8v), we need to do something about 25.11.

What would be the correct action to take here? Can we detect whether the instance is vulnerable by checking some settings at eval time? Some of my ideas:
1. set `N8N_RUNNERS_ENABLED = true` and `N8N_NATIVE_PYTHON_RUNNER = true` on 25.11, I don't if this could break some workflows
2. ask upstream to create a fix on n8n v1 or ask if it was fixed in case the GHSA is inaccurate, finally backport the latest v1
3. backport this breaking change
4. lighter backport: create an `n8n_2` package on 25.11 (remove that next release), add a warning to the module, I imagine this would result in some/many false positives
