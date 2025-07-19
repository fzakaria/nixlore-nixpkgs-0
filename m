From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Sat, 19 Jul 2025 09:44:41 +0000
Message-ID: <426407.c3092217590@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3092217590
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same command succeeds on my main machine which is more up-to-date, and fails on a VM where I test other nixpkgs stuff. The command I used is `nom build nixpkgs/4e08a348d4fb9a9583506fccdafa7a54c1b72ea8#renovate` (same with the commit on this PR)

Partial build log on my VM
```console
renovate> Finished pnpmConfigHook
renovate> configurePhase completed in 39 seconds
renovate> Running phase: buildPhase
renovate> 
renovate> > renovate@41.21.3 build /build/source
renovate> > run-s clean 'generate:*' 'compile:*' create-json-schema
renovate> 
renovate> 
renovate> > renovate@41.21.3 clean /build/source
renovate> > rimraf dist tmp
renovate> 
renovate> 
renovate> > renovate@41.21.3 generate:imports /build/source
renovate> > node tools/generate-imports.mjs
renovate> 
renovate> generating imports
renovate> > data/debian-distro-info.json
renovate> > data/kubernetes-api.json5
renovate> > data/lambda-node-js-schedule.json
renovate> > data/node-js-schedule.json
renovate> > data/ubuntu-distro-info.json
renovate> > node_modules/emojibase-data/en/shortcodes/github.json
renovate> generating hashes
renovate> 
renovate> > renovate@41.21.3 compile:ts /build/source
renovate> > tsc -p tsconfig.app.json
renovate> 
renovate> 
renovate> > renovate@41.21.3 create-json-schema /build/source
renovate> > tsx tools/generate-schema.ts && prettier --write --cache 'renovate-schema.json'
renovate> 
renovate>  INFO: Generating json-schema
renovate> find: './node_modules': No such file or directory
renovate> Lockfile is up to date, resolution step is skipped
renovate> Packages: +770           
renovate> 
renovate>  ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may
 be downloaded from https://registry.npmjs.org/fast-xml-parser/-/fast-xml-parser-4.4.1.tgz.
renovate> Progress: resolved 770, reused 730, downloaded 0, added 729
```
Partial build log on my main
```console
renovate> Finished pnpmConfigHook
renovate> configurePhase completed in 42 seconds
renovate> Running phase: buildPhase
renovate>
renovate> > renovate@41.21.3 build /build/source
renovate> > run-s clean 'generate:*' 'compile:*' create-json-schema
renovate>
renovate>
renovate> > renovate@41.21.3 clean /build/source
renovate> > rimraf dist tmp
renovate>
renovate>
renovate> > renovate@41.21.3 generate:imports /build/source
renovate> > node tools/generate-imports.mjs
renovate>
renovate> generating imports
renovate> > data/debian-distro-info.json
renovate> > data/kubernetes-api.json5
renovate> > data/lambda-node-js-schedule.json
renovate> > data/node-js-schedule.json
renovate> > data/ubuntu-distro-info.json
renovate> > node_modules/emojibase-data/en/shortcodes/github.json
renovate> generating hashes
renovate>
renovate> > renovate@41.21.3 compile:ts /build/source
renovate> > tsc -p tsconfig.app.json
renovate>
renovate>
renovate> > renovate@41.21.3 create-json-schema /build/source
renovate> > tsx tools/generate-schema.ts && prettier --write --cache 'renovate-schema.json'
renovate>
renovate>  INFO: Generating json-schema
renovate> find: './node_modules': No such file or directory
renovate> Lockfile is up to date, resolution step is skipped
renovate> Packages: +770
renovate>
renovate> Progress: resolved 770, reused 770, downloaded 0, added 770, done
renovate>
renovate> dependencies:
renovate> + @aws-sdk/client-codecommit 3.840.0
renovate> + @aws-sdk/client-ec2 3.840.0
renovate> + @aws-sdk/client-ecr 3.840.0
renovate> + @aws-sdk/client-eks 3.840.0
renovate> + @aws-sdk/client-rds 3.840.0
renovate> + @aws-sdk/client-s3 3.840.0
renovate> + @aws-sdk/credential-providers 3.840.0
renovate> + @baszalmstra/rattler 0.2.1
renovate> + @breejs/later 4.2.0
renovate> + @cdktf/hcl2json 0.21.0
renovate> + @opentelemetry/api 1.9.0
renovate> + @opentelemetry/context-async-hooks 2.0.1
renovate> + @opentelemetry/exporter-trace-otlp-http 0.202.0
renovate> + @opentelemetry/instrumentation 0.202.0
renovate> + @opentelemetry/instrumentation-bunyan 0.48.0
renovate> + @opentelemetry/instrumentation-http 0.202.0
renovate> + @opentelemetry/resource-detector-aws 2.2.0
renovate> + @opentelemetry/resource-detector-azure 0.9.0
renovate> + @opentelemetry/resource-detector-gcp 0.36.0
renovate> + @opentelemetry/resource-detector-github 0.31.0
renovate> + @opentelemetry/resources 2.0.1
renovate> + @opentelemetry/sdk-trace-base 2.0.1
renovate> + @opentelemetry/sdk-trace-node 2.0.1
renovate> + @opentelemetry/semantic-conventions 1.34.0
renovate> + @pnpm/parse-overrides 1001.0.0
renovate> + @qnighy/marshal 0.1.3
renovate> + @renovatebot/detect-tools 1.1.0
renovate> + @renovatebot/kbpgp 4.0.1
renovate> + @renovatebot/osv-offline 1.6.5
renovate> + @renovatebot/pep440 4.1.0
renovate> + @renovatebot/ruby-semver 4.0.0
renovate> + @sindresorhus/is 7.0.2
renovate> + @yarnpkg/core 4.4.2
renovate> + @yarnpkg/parsers 3.0.3
renovate> + agentkeepalive 4.6.0
renovate> + async-mutex 0.5.0
renovate> + auth-header 1.0.0
renovate> + aws4 1.13.2
renovate> + azure-devops-node-api 15.1.0
renovate> + bunyan 1.8.15
renovate> + cacache 19.0.1
renovate> + chalk 5.4.1
renovate> + changelog-filename-regex 2.0.1
renovate> + clean-git-ref 2.0.1
renovate> + commander 14.0.0
renovate> + conventional-commits-detector 1.0.3
renovate> + croner 9.1.0
renovate> + cronstrue 2.61.0
renovate> + deepmerge 4.3.1
renovate> + dequal 2.0.3
renovate> + detect-indent 7.0.1
renovate> + diff 8.0.2
renovate> + editorconfig 3.0.0
renovate> + email-addresses 5.0.0
renovate> + emoji-regex 10.4.0
renovate> + emojibase 16.0.0
renovate> + emojibase-regex 16.0.0
renovate> + extract-zip 2.0.1
renovate> + find-packages 10.0.4
renovate> + find-up 7.0.0
renovate> + fs-extra 11.3.0
renovate> + git-url-parse 16.1.0
renovate> + github-url-from-git 1.5.0
renovate> + glob 11.0.3
renovate> + global-agent 3.0.0
renovate> + good-enough-parser 1.1.23
renovate> + google-auth-library 10.1.0
renovate> + got 11.8.6
renovate> + graph-data-structure 4.5.0
renovate> + handlebars 4.7.8
renovate> + ignore 7.0.5
renovate> + ini 5.0.0
renovate> + json-dup-key-validator 1.0.3
renovate> + json-stringify-pretty-compact 4.0.0
renovate> + json5 2.2.3
renovate> + jsonata 2.0.6
renovate> + jsonc-parser 3.3.1
renovate> + klona 2.0.6
renovate> + luxon 3.6.1
renovate> + markdown-it 14.1.0
renovate> + markdown-table 3.0.4
renovate> + minimatch 10.0.3
renovate> + moo 0.5.2
renovate> + ms 2.1.3
renovate> + nanoid 5.1.5
renovate> + neotraverse 0.6.18
renovate> + node-html-parser 7.0.1
renovate> + p-all 5.0.0
renovate> + p-map 7.0.3
renovate> + p-queue 8.1.0
renovate> + p-throttle 7.0.0
renovate> + parse-link-header 2.0.0
renovate> + prettier 3.6.2
renovate> + protobufjs 7.5.3
renovate> + punycode 2.3.1
renovate> + redis 4.7.1
renovate> + remark 15.0.1
renovate> + remark-github 12.0.0
renovate> + safe-stable-stringify 2.5.0
renovate> + sax 1.4.1
renovate> + semver 7.7.2
renovate> + semver-stable 3.0.0
renovate> + semver-utils 1.1.4
renovate> + shlex 2.1.2
renovate> + simple-git 3.28.0
renovate> + slugify 1.6.6
renovate> + source-map-support 0.5.21
renovate> + toml-eslint-parser 0.10.0
renovate> + tslib 2.8.1
renovate> + upath 2.0.1
renovate> + url-join 5.0.0
renovate> + validate-npm-package-name 6.0.1
renovate> + vuln-vects 1.1.0
renovate> + xmldoc 2.0.2
renovate> + yaml 2.8.0
renovate> + zod 3.25.67
renovate>
renovate> optionalDependencies:
renovate> + better-sqlite3 12.2.0
renovate> + openpgp 6.1.1
renovate> + re2 1.22.1
renovate>
renovate> devDependencies: skipped
renovate>
renovate> Done in 4.9s using pnpm v10.13.1
```
Note that `renovate> find: './node_modules': No such file or directory` is in both of the log files, can you fix that?

Building `renovate.pnpmDeps` succeeds on both machines, I think we discovered yet another PNPM bug, I'm not sure how to even start debugging it
