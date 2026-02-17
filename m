From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.argostranslate: add missing dependency sacremoses
Date: Tue, 17 Feb 2026 03:50:17 +0000
Message-ID: <491264.c3912075688@nixpkgs.nixlore.dev>
In-Reply-To: <491264@nixpkgs.nixlore.dev>
References: <491264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491264#issuecomment-3912075688
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, I get the following error when I try to use libretranslate:

```
ERROR:libretranslate.app:Exception on /translate [POST]
Traceback (most recent call last):
  File "/nix/store/ry2l9n0x95gjbcl0iifl83yvq6dhqima-python3.13-flask-3.1.2/lib/python3.13/site-packages/flask/app.py", line 1511, in wsgi_app
    response = self.full_dispatch_request()
  File "/nix/store/ry2l9n0x95gjbcl0iifl83yvq6dhqima-python3.13-flask-3.1.2/lib/python3.13/site-packages/flask/app.py", line 919, in full_dispatch_request
    rv = self.handle_user_exception(e)
  File "/nix/store/ry2l9n0x95gjbcl0iifl83yvq6dhqima-python3.13-flask-3.1.2/lib/python3.13/site-packages/flask/app.py", line 917, in full_dispatch_request
    rv = self.dispatch_request()
  File "/nix/store/ry2l9n0x95gjbcl0iifl83yvq6dhqima-python3.13-flask-3.1.2/lib/python3.13/site-packages/flask/app.py", line 902, in dispatch_request
    return self.ensure_sync(self.view_functions[rule.endpoint])(**view_args)  # type: ignore[no-any-return]
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/hsa7wbsfdsklmzbmsppiippsb2z3j3fh-python3.13-libretranslate-1.9.0/lib/python3.13/site-packages/libretranslate/app.py", line 409, in time_func
    return func(*a, **kw)
  File "/nix/store/hsa7wbsfdsklmzbmsppiippsb2z3j3fh-python3.13-libretranslate-1.9.0/lib/python3.13/site-packages/libretranslate/app.py", line 381, in func
    return f(*a, **kw)
  File "/nix/store/hsa7wbsfdsklmzbmsppiippsb2z3j3fh-python3.13-libretranslate-1.9.0/lib/python3.13/site-packages/libretranslate/app.py", line 870, in translate
    raise e
  File "/nix/store/hsa7wbsfdsklmzbmsppiippsb2z3j3fh-python3.13-libretranslate-1.9.0/lib/python3.13/site-packages/libretranslate/app.py", line 851, in translate
    hypotheses = translator.hypotheses(q, num_alternatives + 1)
  File "/nix/store/06sqza9r1fgyi9hvs9dinvwsj4wdsi25-python3.13-argostranslate-1.9.6/lib/python3.13/site-packages/argostranslate/translate.py", line 296, in hypotheses
    translated_paragraph = self.underlying.hypotheses(
        paragraph, num_hypotheses
    )
  File "/nix/store/06sqza9r1fgyi9hvs9dinvwsj4wdsi25-python3.13-argostranslate-1.9.6/lib/python3.13/site-packages/argostranslate/translate.py", line 173, in hypotheses
    apply_packaged_translation(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^
        self.pkg, paragraph, self.translator, num_hypotheses
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/06sqza9r1fgyi9hvs9dinvwsj4wdsi25-python3.13-argostranslate-1.9.6/lib/python3.13/site-packages/argostranslate/translate.py", line 454, in apply_packaged_translation
    tokenized = [pkg.tokenizer.encode(sentence) for sentence in sentences]
                 ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/06sqza9r1fgyi9hvs9dinvwsj4wdsi25-python3.13-argostranslate-1.9.6/lib/python3.13/site-packages/argostranslate/tokenizer.py", line 54, in encode
    self.lazy_load()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/06sqza9r1fgyi9hvs9dinvwsj4wdsi25-python3.13-argostranslate-1.9.6/lib/python3.13/site-packages/argostranslate/tokenizer.py", line 42, in lazy_load
    from sacremoses.tokenize import MosesTokenizer, MosesDetokenizer
ModuleNotFoundError: No module named 'sacremoses'
```
