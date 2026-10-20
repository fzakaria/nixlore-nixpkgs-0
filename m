From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metalang99: init at 1.13.5, datatype99: init at 1.6.5, slice99: init at 0.7.8, interface99: init at 1.0.2
Date: Tue, 20 Oct 2026 18:19:12 +0000
Message-ID: <482412.r5589607715@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412#pullrequestreview-5589607715
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me!

It would be nice to add a small compilation test, though.

For example, with `runCommandCC` added to `datatype99`’s arguments:
```nix
passthru.tests.compile = runCommandCC "datatype99-compile-test" {
  strictDeps = true;
  buildInputs = [ finalAttrs.finalPackage ];
} ''
  $CC -std=c99 -x c -o "$out" - <<'EOF'
  #include <datatype99.h>

  datatype(Number, (NumberValue, int));

  int main(void) {
      Number number = NumberValue(42);
      match(number) {
          of(NumberValue, value) return *value != 42;
      }
      return 1;
  }
  EOF
'';
```
This also checks that `metalang99` gets picked up automatically. I tested it locally on `x86_64-linux`; it compiled and the executable ran successfully.

_Assisted-by: Codex (GPT-6 Astra)_

Reviewed-by: iamanaws <iamanaws@users.noreply.github.com>
