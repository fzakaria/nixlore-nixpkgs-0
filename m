From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srsran: adjust repo, set structuredAttrs, change description, add maintainer, fix cmake variable for lte rates parameter
Date: Sun, 31 May 2026 18:46:00 +0000
Message-ID: <526451.c4587694189@nixpkgs.nixlore.dev>
In-Reply-To: <526451@nixpkgs.nixlore.dev>
References: <526451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526451#issuecomment-4587694189
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build logs, I noticed `ENABLE_LTE_RATES` doesn't exit.

> srsran> CMake Warning:
> srsran>   Manually-specified variables were not used by the project:
> srsran>     ...
> srsran>     ENABLE_LTE_RATES

Looking at the code I found `USE_LTE_RATES` which seams to be the correct variable name:
https://github.com/search?q=repo%3Asrsran%2FsrsRAN_4G%20USE_LTE_RATES&type=code
