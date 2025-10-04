From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: fix build on x86_64-darwin
Date: Sat, 04 Oct 2025 15:16:42 +0000
Message-ID: <448459.c3368335019@nixpkgs.nixlore.dev>
In-Reply-To: <448459@nixpkgs.nixlore.dev>
References: <448459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448459#issuecomment-3368335019
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448459`
Commit: [`2fb13b8a08011708288d3230290257e3f43ed405`](https://github.com/NixOS/nixpkgs/commit/2fb13b8a08011708288d3230290257e3f43ed405) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fb13b8a08011708288d3230290257e3f43ed405..pull/448459/head))
Merge: [`6cc1fda646f364be89c417ce48d24bde0aa486d7`](https://github.com/NixOS/nixpkgs/commit/6cc1fda646f364be89c417ce48d24bde0aa486d7)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18245445998

---
### `x86_64-linux`

  :x: 1 package failed to build:

- reproxy

---

Error logs: `x86_64-linux`

reproxy
<pre>            	Error:      	Received unexpected error:
            	            	Get &quot;http://localhost:47320/api/something&quot;: dial tcp [::1]:47320: connect: connection refused
            	Test:       	TestHttp_DoWithRedirects/localhost_to_example.com
    --- FAIL: TestHttp_DoWithRedirects/127.0.0.1_to_example.com (0.00s)
        proxy_test.go:649:
            	Error Trace:	/build/source/app/proxy/proxy_test.go:649
            	Error:      	Received unexpected error:
            	            	Get &quot;http://127.0.0.1:47320/api/something&quot;: dial tcp 127.0.0.1:47320: connect: connection refused
            	Test:       	TestHttp_DoWithRedirects/127.0.0.1_to_example.com
2025/10/04 14:31:03 INFO  proxy  static: localhost ^/api/(.*) -&gt; http://127.0.0.1:36073/123/$1
2025/10/04 14:31:03 INFO  proxy  static: 127.0.0.1 ^/api/(.*) -&gt; http://127.0.0.1:36073/567/$1
2025/10/04 14:31:03 [WARN] can&#x27;t register prometheus totalRequests, duplicate metrics collector registration attempted
2025/10/04 14:31:03 [WARN] can&#x27;t register prometheus responseStatus, duplicate metrics collector registration attempted
2025/10/04 14:31:03 [WARN] can&#x27;t register prometheus httpDuration, duplicate metrics collector registration attempted
2025/10/04 14:31:03 INFO  activate http proxy server on 127.0.0.1:46474
2025/10/04 14:31:03 INFO  POST - /api/something - 127.0.0.1 - 127.0.0.1 - 200 (23) - 290.031µs
2025/10/04 14:31:03 INFO  POST - /api/something - 127.0.0.1 - 127.0.0.1 - 413 (0) - 1.292µs
FAIL
FAIL	github.com/umputun/reproxy/app/proxy	1.065s
FAIL</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reproxy

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- reproxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- reproxy
