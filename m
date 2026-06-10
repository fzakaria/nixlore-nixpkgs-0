From: "yunusey" <yunusey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 10 Jun 2026 04:23:43 +0000
Message-ID: <530138.r4463978782@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#pullrequestreview-4463978782
X-GitHub-Login: yunusey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I was just starting to look into this myself when I saw your PR. Great work! In case these are helpful, I have a couple of suggestions.

It looks like `PROTON_UNSAFE_SECRETS` was added to bypass the `libsecret` error, but we shouldn't include that in the default config. That flag disables secure storage, forcing the auth token to be saved as plaintext JSON. The intended behavior is to use the system keyring.

The [code comments](https://github.com/ProtonDriveApps/sdk/blob/61a70d4b6e5ccd6a1634bda87335d7a17f5a7d13/js/cli/src/config.ts#L46-L47) confirm this flag is meant for testing only. I think the better path forward is fixing the `libsecret` setup rather than masking the error.

I left a couple of direct suggestions below, but if you would like to take a look at my implementation (it is a simple draft), you can check it [here](https://github.com/NixOS/nixpkgs/compare/master...yunusey:nixpkgs:init-proton-drive-cli?expand=1).
