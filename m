From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless-ngx: PDF conversion fails due to gotenberg version
Date: Mon, 07 Dec 2026 18:07:00 +0000
Message-ID: <598858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598858
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

paperless-ngx isn't compatible with gotenberg 9 yet which makes PDF conversion fail (in some cases?).
See: https://github.com/paperless-ngx/paperless-ngx/issues/14839

I currently get the following error:
```
validate form data: form field 'pdfa' is unknown to this route; Gotenberg 9 renamed it 'nativePdfa'
````

### Steps to reproduce

Drag an ODT file into paperless-ngx.

### Expected behaviour

PDF conversion succeeds.

### Screenshots

_No response_

### Relevant log output

paperless-task-queue.service

```console
[2026-12-07 18:35:55,721] [ERROR] [paperless.consumer] [9b2fe2bb] Error occurred while consuming document ...: Error while converting document to PDF:
Traceback (most recent call last):
  File "/nix/store/zw6g45rjvlmlwp9symx5cmzwzdc6m4j4-python3.14-gotenberg-client-1.2.0/lib/python3.14/site-packages/gotenberg_client/_http_backends/_httpx.py", line 40, in raise_for_status
    self._response.raise_for_status()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/kslr9ga3902slqbsh83lqr6gwz4q6cwb-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_models.py", line 829, in raise_for_status
    raise HTTPStatusError(message, request=request, response=self)
httpx.HTTPStatusError: Client error '400 Bad Request' for url 'http://127.0.0.1:3000/forms/libreoffice/convert'
For more information check: https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/400
The above exception was the direct cause of the following exception:
Traceback (most recent call last):
  File "/nix/store/ykjxhhf52ljxjzh09kxibsb7ps4fnk75-paperless-ngx-3.5.1/lib/paperless-ngx/src/paperless/parsers/tika.py", line 449, in _convert_to_pdf
    response = route.run()
  File "/nix/store/zw6g45rjvlmlwp9symx5cmzwzdc6m4j4-python3.14-gotenberg-client-1.2.0/lib/python3.14/site-packages/gotenberg_client/_base/routes.py", line 446, in run
    response = self._post_data()
  File "/nix/store/zw6g45rjvlmlwp9symx5cmzwzdc6m4j4-python3.14-gotenberg-client-1.2.0/lib/python3.14/site-packages/gotenberg_client/_base/routes.py", line 372, in _post_data
    resp.raise_for_status()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/zw6g45rjvlmlwp9symx5cmzwzdc6m4j4-python3.14-gotenberg-client-1.2.0/lib/python3.14/site-packages/gotenberg_client/_http_backends/_httpx.py", line 42, in raise_f>
    raise HttpStatusError(response=self) from e
gotenberg_client._errors.HttpStatusError
```

gotenberg.service

```console
{"ts":1796664955.7064602,"level":"error","msg":"validate form data: form field 'pdfa' is unknown to this route; Gotenberg 9 renamed it 'nativePdfa', or add {\"op\":\"remediate\",\"profile\":\"PDF/A-2b\"} to 'stages'","logger":"api","log_type":"access","correlation_id":"...","remote_ip":"127.0.0.1","host":"127.0.0.1:3000","uri":"/forms/libreoffice/convert","method":"POST","path":"/forms/libreoffice/convert","referer":"","user_agent":"gotenberg-client/1.2.0","status":400,"latency":33474791,"latency_human":"33.474791ms","bytes_in":47898,"bytes_out":158,"trace_id":"...","span_id":"..."}
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/yz0i776xhxf4b7q61jwh4al5fllcx4g4-source`

### Notify maintainers

@leona-ya @SuperSandro2000 @erikarvstedt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598858
