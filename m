From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Add tests.withChecks passthru to run tests
Date: Tue, 30 Sep 2025 22:17:39 +0000
Message-ID: <435033.c3353972840@nixpkgs.nixlore.dev>
In-Reply-To: <435033@nixpkgs.nixlore.dev>
References: <435033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435033#issuecomment-3353972840
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@balsoft In addition to addressing your comment (and other improvements to the patch), I removed this:

```bash
# Fail if diff fails at the end of each test script
for check in tests/run-*; do
  # Append "exit $?" at the very end of the file
  sed -i '$aexit $?' "$check"
done
```

Everything works (or fails when expected) as it should, I guess that part isn't necessary after all. As a reminder, all the test files look like 
```bash
${THIS_SH} ./arith.tests > ${BASH_TSTOUT} 2>&1
diff ${BASH_TSTOUT} arith.right && rm -f ${BASH_TSTOUT}
```

If the `diff` fails (aka there is a diff), the output doesn't get removed and it exits with 1. That exit code is already caught in the `if sh $x; then`, so nothing else should be needed.
