From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.19.0 -> 22.20.0
Date: Tue, 30 Sep 2025 11:31:16 +0000
Message-ID: <445791.c3351553758@nixpkgs.nixlore.dev>
In-Reply-To: <445791@nixpkgs.nixlore.dev>
References: <445791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445791#issuecomment-3351553758
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the sandbox enabled I get a test failure on aarch64-darwin

```
not ok 4366 parallel/test-http2-close-while-writing
  ---
  duration_ms: 360106.19900
  severity: fail
  exitcode: -15
  stack: |-
    timeout
  ...

Failed tests:
out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-22.20.0.drv-0/node-v22.20.0/test/parallel/test-http2-close-while-writing.js
make: *** [Makefile:589: test-ci-js] Error 1
```

Now retrying with `--option sandbox false`.
