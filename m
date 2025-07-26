From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.85
Date: Sat, 26 Jul 2025 22:00:39 +0000
Message-ID: <428586.c3123434683@nixpkgs.nixlore.dev>
In-Reply-To: <428586@nixpkgs.nixlore.dev>
References: <428586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428586#issuecomment-3123434683
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you happen to know whether the problem originates upstream or if it’s specific

When you build it, as it is in this PR, it returns an error, and if you check the package.json in /nix/store, the octokit/rest package is not there:

`bat /nix/store/f2hdh39p5dj8pxybz478ij2589cpadzv-source/packages/opencode/package.json`
```json
{
  "$schema": "https://json.schemastore.org/package.json",
  "version": "0.0.5",
  "name": "opencode",
  "type": "module",
  "private": true,
  "scripts": {
    "typecheck": "tsc --noEmit",
    "dev": "bun run ./src/index.ts"
  },
  "bin": {
    "opencode": "./bin/opencode"
  },
  "exports": {
    "./*": "./src/*.ts"
  },
  "devDependencies": {
    "@ai-sdk/amazon-bedrock": "2.2.10",
    "@ai-sdk/anthropic": "1.2.12",
    "@octokit/webhooks-types": "7.6.1",
    "@standard-schema/spec": "1.0.0",
    "@tsconfig/bun": "1.0.7",
    "@types/bun": "latest",
    "@types/turndown": "5.0.5",
    "@types/yargs": "17.0.33",
    "typescript": "catalog:",
    "vscode-languageserver-types": "3.17.5",
    "zod-to-json-schema": "3.24.5"
  },
  "dependencies": {
    "@actions/core": "1.11.1",
    "@actions/github": "6.0.1",
    "@clack/prompts": "0.11.0",
    "@hono/zod-validator": "0.4.2",
    "@modelcontextprotocol/sdk": "1.15.1",
    "@openauthjs/openauth": "0.4.3",
    "@standard-schema/spec": "1.0.0",
    "@zip.js/zip.js": "2.7.62",
    "ai": "catalog:",
    "decimal.js": "10.5.0",
    "diff": "8.0.2",
    "gray-matter": "4.0.3",
    "hono": "4.7.10",
    "hono-openapi": "0.4.8",
    "isomorphic-git": "1.32.1",
    "open": "10.1.2",
    "remeda": "2.22.3",
    "turndown": "7.2.0",
    "vscode-jsonrpc": "8.2.1",
    "xdg-basedir": "5.1.0",
    "yargs": "18.0.0",
    "zod": "catalog:",
    "zod-openapi": "4.1.0"
  }
}
```
The patch in the opencode derivation and don't work. Then I need to move the patch to the node_modules derivation. Then I need to update the hash _(you will need to update the rest of the hashes)_
