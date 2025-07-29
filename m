From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 15:44:16 +0000
Message-ID: <429273.c3133091378@nixpkgs.nixlore.dev>
In-Reply-To: <429273@nixpkgs.nixlore.dev>
References: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273#issuecomment-3133091378
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the root cause remains unclear

Oktokit/rest is here: https://github.com/sst/opencode/blob/862a50d61de5d054418ae205c7f791d1e3cbc081/packages/opencode/src/cli/cmd/github.ts#L6

If you clone the `sst/opencode` repo, move to `./opencode` and make `bun i --frozen-lockfile` there isn't an issue:
```bash
    bun i --frozen-lockfile
bun install v1.2.18 (0d4089ea)

$ ./scripts/hooks
✅ Pre-push hook installed

+ @ai-sdk/amazon-bedrock@2.2.10 (v2.2.12 available)
+ @ai-sdk/anthropic@1.2.12
+ @octokit/webhooks-types@7.6.1
+ @standard-schema/spec@1.0.0
+ @tsconfig/bun@1.0.7 (v1.0.8 available)
+ @types/bun@1.2.19
+ @types/turndown@5.0.5
+ @types/yargs@17.0.33
+ typescript@5.8.2
+ vscode-languageserver-types@3.17.5
+ zod-to-json-schema@3.24.5
+ @actions/core@1.11.1
+ @actions/github@6.0.1
+ @clack/prompts@0.11.0
+ @hono/zod-validator@0.4.2 (v0.7.2 available)
+ @modelcontextprotocol/sdk@1.15.1 (v1.17.0 available)
+ @openauthjs/openauth@0.4.3
+ @standard-schema/spec@1.0.0
+ @zip.js/zip.js@2.7.62 (v2.7.69 available)
+ ai@5.0.0-beta.21
+ decimal.js@10.5.0 (v10.6.0 available)
+ diff@8.0.2
+ gray-matter@4.0.3
+ hono@4.7.10 (v4.8.10 available)
+ hono-openapi@0.4.8
+ isomorphic-git@1.32.1 (v1.32.2 available)
+ open@10.1.2
+ remeda@2.22.3 (v2.27.0 available)
+ turndown@7.2.0
+ vscode-jsonrpc@8.2.1
+ xdg-basedir@5.1.0
+ yargs@18.0.0
+ zod@3.25.49
+ zod-openapi@4.1.0 (v5.3.0 available)

1144 packages installed [13.42s]
```
I think the issue is how we handle the bun instalation in our nix package.
