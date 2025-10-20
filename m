From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Mon, 20 Oct 2025 17:01:14 +0000
Message-ID: <453892.c3422984139@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3422984139
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I intentionally used `nodejs_24` and `pnpm_10` based on the upstream specifications in [package.json](https://github.com/ryoppippi/ccusage/blob/v17.1.3/package.json):

  ```json
  "packageManager": "pnpm@10.16.1"
  ```

  ```json
  "devEngines": {
    "runtime": [
      {
        "name": "node",
        "version": "^24.4.0",
        "onFail": "download"
      }
    ]
  }
  ```

However, I tested the build with the default `pnpm` and it works fine, so I'll change `pnpm_10` to `pnpm`.

For Node.js, I tested with `nodejs` (22.19.0) and the build fails with a syntax error about the `using` keyword. The codebase uses `using` in [`packages/internal/src/pricing.ts`](https://github.com/ryoppippi/ccusage/blob/v17.1.3/packages/internal/src/pricing.ts), which is part of the [Explicit Resource Management proposal](https://github.com/tc39/proposal-explicit-resource-management) and is only supported in Node.js 24+. Therefore, `nodejs_24` is required.
