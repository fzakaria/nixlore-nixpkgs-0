From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcron: 1.2.1 -> 1.2.3
Date: Wed, 22 Jul 2026 22:59:19 +0000
Message-ID: <543593.c5052471108@nixpkgs.nixlore.dev>
In-Reply-To: <543593@nixpkgs.nixlore.dev>
References: <543593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543593#issuecomment-5052471108
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:
```
% cat /nix/var/nix/builds/nix-3201-1528908084/mcron-1.2.3/tests/vixie-specification.log
test-name: #f
location: ./tests/vixie-specification.scm:70
source:
+ (test-assert
+  "User schedule has exactly 2 matching jobs"
+  (lset= string=?
+         '("cd / && run baz" "foo -x /tmp/example || bar")
+         (map job:displayable (schedule-user schedule))))
actual-value: #t
result: PASS

test-name: #f
location: ./tests/vixie-specification.scm:76
source:
+ (test-assert
+  "Job environment matches configuration"
+  (every (lambda (j)
+           (lset= equal? '(("FOO" . "x") ("BAR" . "y")) (job:environment j)))
+         (schedule-user schedule)))
actual-value: #t
result: PASS

Backtrace:
           7 (primitive-load "/nix/var/nix/builds/nix-3201-1528908084/mcron-1.2.3/./build-aux/test-driver.scm")
In ice-9/eval.scm:
    619:8  6 (_ #(#(#<directory (guile-user) 10537bc80> ((() "./tests/vixie-specification.scm") (expect-failure . "no") (enable-hard-errors . "yes") (color-tests . "yes") (trs-file . "tests/vixie-specification.trs") (log-file . "tests/vixie-specification.log") (test-name . "tests/vixie-specification.scm"))) #<procedure option (a b)>))
    619:8  5 (_ #(#(#(#(#(#(#(#(#<directory (guile-user) 10537bc80> ("./tests/vixie-specification.scm") #<procedure option (a b)> ((() "./tests/vixie-specification.scm") (expect-failure . "no") (enable-hard-errors . "yes") (color-tests . "yes") (trs-file . "tests/vixie-specification.trs") (log-file . "tests/vixie-specification.log") (test-name . "tests/vixie-specification.scm")))) #<procedure failure ()>) "./tests/vixie-specification.scm" ()) "./tests/vixie-specification.scm") ()) #<ou?> ?) ?))
In ice-9/boot-9.scm:
    161:2  4 (with-fluid* _ _ _)
In unknown file:
           3 (primitive-load "./tests/vixie-specification.scm")
In ice-9/boot-9.scm:
    151:2  2 (dynamic-wind #<procedure 106032d40 at ice-9/boot-9.scm:818:2 _> #<procedure 106032d20 at ice-9/eval.scm:330:13 ()> #<procedure 106032d00 at ice-9/eval.scm:330:13 ()>)
In ice-9/eval.scm:
    619:8  1 (_ #(#(#<directory (guile-user) 10537bc80>)))
In mcron/vixie-specification.scm:
   188:17  0 (_ _ 11 . _)

mcron/vixie-specification.scm:188:17: Throw to key `mcron-error' with args `(11 "file-TUcnPo:4: Bad job line in /etc/crontab.")'.
```
