From: "ui-1" <ui-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl-impersonate: adopt, switch to maintained fork and update 1.5.6 -> 2.1.0
Date: Wed, 19 Aug 2026 21:27:26 +0000
Message-ID: <554045.c5348204300@nixpkgs.nixlore.dev>
In-Reply-To: <554045@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045#issuecomment-5348204300
X-GitHub-Login: ui-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl-cffi is 0.15.0 in nixpkgs, which [asserts for the string 'SSL certificate problem'](https://github.com/lexiforest/curl_cffi/blob/0e219c43701f955436ef4a20486a7237a417dbc6/tests/unittest/test_async_session.py#L194). Newer curl reports the same error code (60) with different wording, and curl-cffi 0.16.0 already [checks the error code instead of wording](https://github.com/lexiforest/curl_cffi/blob/965508e0cd777369bd2f825162da6dbde9140f4e/tests/unittest/test_async_session.py#L314).

@chuangzhu @sarahec ideas? patch the test or bump to 0.16.0?

While at it, I see [here](https://github.com/NixOS/nixpkgs/blob/13603c69534583bae748413c7cfcb4ed73017352/pkgs/development/python-modules/curl-cffi/default.nix#L96) that some tests are disabled for curl-impersonate not supporting chrome136 and chrome142. Both are supported now after this PR, so you might be able to enable those tests now
