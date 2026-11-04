From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.CGI: security issues < 5.00
Date: Wed, 04 Nov 2026 08:16:42 +0000
Message-ID: <583064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583064
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3316)

## [CVE-2026-120641](https://tracker.security.nixos.org/suggestions/by-id/65328) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120641))

**CGI versions before 5.00 for Perl return upload filenames with any client-supplied path, including ../ and Windows paths**
CGI versions before 5.00 for Perl return upload filenames with any client-supplied path, including ../ and Windows paths.

The name returned for an uploaded file is the filename parameter of the part's Content-Disposition header, unchanged.

An application that saves the upload under this name can be made to write outside the intended directory.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/5379eb18e87b7f985613f5c4f7bae94478a4fa2f.patch (`patch`)

## [CVE-2026-120631](https://tracker.security.nixos.org/suggestions/by-id/65340) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120631))

**CGI::Cookie versions from 4.67 before 5.00 for Perl allow denial of service via the client cookie expires value used as a regex in parse**
CGI::Cookie versions from 4.67 before 5.00 for Perl allow denial of service via the client cookie expires value used as a regex in parse.

CGI's cookie method reads the Cookie request header through parse, which interpolates the header's expires value unescaped into the substitution pattern that removes it from the cookie string.

A client can make the request die with an invalid pattern, or tie up the process with one that backtracks catastrophically.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI/Cookie.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/95e044af2ec24d99a61e99d6291580ad47aff641.patch (`patch`)

## [CVE-2026-120638](https://tracker.security.nixos.org/suggestions/by-id/65380) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120638))

**CGI versions before 5.00 for Perl allow open redirects via HTML entity decoding of the URL after application validation in redirect**
CGI versions before 5.00 for Perl allow open redirects via HTML entity decoding of the URL after application validation in redirect.

redirect decodes HTML entities in its URL before writing the Location header, so a URL the application has already validated can change meaning. For example, /&#47;evil.example/ becomes //evil.example/ and sends the user to another host.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/7733c2753f4f240012097507cda2b6e87ae46db4.patch (`patch`)

## [CVE-2026-120639](https://tracker.security.nixos.org/suggestions/by-id/65404) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120639))

**CGI versions before 5.00 for Perl allow HTTP header injection via entity decoding after the newline check in header and unchecked values in multipart_start and do_push**
CGI versions before 5.00 for Perl allow HTTP header injection via entity decoding after the newline check in header and unchecked values in multipart_start and do_push.

With autoEscape off, header decodes HTML entities in extra header values after its newline check, so an encoded CR or LF reaches the response. multipart_start does not check header values for newlines, and do_push does not check the type it prints in each part.

An application that passes request data into these header values can be made to add headers or split the response.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/69955309d371c8093d11cf12e3ddef491537ffad.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/7733c2753f4f240012097507cda2b6e87ae46db4.patch (`patch`)

## [CVE-2026-120648](https://tracker.security.nixos.org/suggestions/by-id/65407) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120648))

**CGI versions before 5.00 for Perl allow HTML injection via text containing --> in comment**
CGI versions before 5.00 for Perl allow HTML injection via text containing --> in comment.

Arguments are placed between  without escaping, so text containing --> closes the comment early.

An application that passes request data to comment can be made to inject HTML into the page.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/6a17eb84703d84bca86b0079f5870ca9c921ffd4.patch (`patch`)

## [CVE-2026-120644](https://tracker.security.nixos.org/suggestions/by-id/65410) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120644))

**CGI::Cookie versions before 5.00 for Perl allow cookie attribute injection via unvalidated path, domain and expires values**
CGI::Cookie versions before 5.00 for Perl allow cookie attribute injection via unvalidated path, domain and expires values.

The path, domain and expires values are written into the Set-Cookie header without checking for semicolons or control characters.

An application that sets them from request data can be made to add other cookie attributes, such as Domain or SameSite.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI/Cookie.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/0b3527faaa9de55f79ca7d59dd3bcfb2c5540e00.patch (`patch`)

## [CVE-2026-120646](https://tracker.security.nixos.org/suggestions/by-id/65457) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120646))

**CGI versions from 4.71 before 5.00 for Perl allow denial of service via a plain string dereferenced as a symbolic reference in uploadInfo**
CGI versions from 4.71 before 5.00 for Perl allow denial of service via a plain string dereferenced as a symbolic reference in uploadInfo.

uploadInfo dereferences its argument and calls its filename method without checking that it is an upload filehandle. A plain string naming a defined global variable, such as the parameter value from ?upload=0, is treated as a symbolic reference, and the method call on it dies.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/a14a7decfdc18f2daf436d30df9b543e3f0f8da3.patch (`patch`)

## [CVE-2026-120642](https://tracker.security.nixos.org/suggestions/by-id/65532) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120642))

**CGI versions before 5.00 for Perl return request-derived values untainted under taint mode**
CGI versions before 5.00 for Perl return request-derived values untainted under taint mode.

The upload filename, uploadInfo values, some path_info and script_name values, Accept results, and the name lists from url_param and cookie are returned without the taint flag, as is a cookie named expires from 4.67 on.

These values come from regex captures or hash keys, which Perl does not taint, so they pass -T checks unvalidated.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/6ae50ce84073b8f68a6e3750479de70d5b8f2dcf.patch (`patch`)

## [CVE-2026-120635](https://tracker.security.nixos.org/suggestions/by-id/65590) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120635))

**CGI versions before 5.00 for Perl allow form fields to be smuggled past proxies and WAFs via multipart parsing that differs from the RFCs**
CGI versions before 5.00 for Perl allow form fields to be smuggled past proxies and WAFs via multipart parsing that differs from the RFCs.

The multipart/form-data parser matches the boundary anywhere rather than at the start of a line, uses the boundary without its leading -- for some client-supplied User-Agent values, finds the Content-Disposition name and filename inside the quoted values of other parameters, and corrupts parts when the boundary nears the 4096-byte read size.

### References

- https://www.rfc-editor.org/rfc/rfc2046#section-5.1.1 (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/f719fc08e8756708bcd4f1e357d5c0f8702f85dd.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/cbf04979f9974458ac223793bbd9d0b6a772aa66.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/fe9516804d59a3774e280c15dbb7072fbd0ba5f1.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/e0ef8f4248c6ae3025749040d8595d206b6a1b49.patch (`patch`)

## [CVE-2026-120633](https://tracker.security.nixos.org/suggestions/by-id/65629) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120633))

**CGI versions before 5.00 for Perl trust the client X-Forwarded-Host header in url, self_url, virtual_host and virtual_port**
CGI versions before 5.00 for Perl trust the client X-Forwarded-Host header in url, self_url, virtual_host and virtual_port.

These take the host name and port from the X-Forwarded-Host request header when present, and otherwise from Host, without validating either. The URLs from url and self_url are the default redirect location and the start_html(-base=>1) base href, and the default start_form action when REQUEST_URI is not set.

A client can poison shared caches, and URLs the application stores or sends, with redirects, links and scripts that point at a host it controls.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/d76752a5e8dfd365b0fe3a0b9a7da6c054e856af.patch (`patch`)

## [CVE-2026-120651](https://tracker.security.nixos.org/suggestions/by-id/65714) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120651))

**CGI versions before 5.00 for Perl allow an infinite loop on a short request body when $DISABLE_UPLOADS is set**
CGI versions before 5.00 for Perl allow an infinite loop on a short request body when $DISABLE_UPLOADS is set.

When $CGI::PUTDATA_UPLOAD or an upload hook is set, read_postdata_putdata takes a request body that is not a form submission. With $CGI::DISABLE_UPLOADS set, it discards the body by reading until Content-Length bytes have arrived. Once a body shorter than its Content-Length runs out, every read returns 0, so the loop never ends.

A client can keep a server process spinning with one such request.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/16d9f61acf8b844b7360e8d726338e3ce34dfa9f.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/8a78305065690461ae283fa24e5ebe4ec8a22fbc.patch (`patch`)

## [CVE-2026-120645](https://tracker.security.nixos.org/suggestions/by-id/65718) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120645))

**CGI versions before 5.00 for Perl allow denial of service via submitted values used as a regex for optgroup selection in scrolling_list**
CGI versions before 5.00 for Perl allow denial of service via submitted values used as a regex for optgroup selection in scrolling_list.

When rendering option groups, scrolling_list marks the selected options by interpolating each selected value, by default taken from the request parameters, unescaped into a substitution pattern.

A client can make the request die with an invalid pattern, or tie up the process with one that backtracks heavily.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/824956fbb0c4eb77044ba2dc9180a30df12cb309.patch (`patch`)

## [CVE-2026-120643](https://tracker.security.nixos.org/suggestions/by-id/65751) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120643))

**CGI versions from 4.62 before 5.00 for Perl allow cross-site scripting via a raw apostrophe in URLs returned by url and self_url**
CGI versions from 4.62 before 5.00 for Perl allow cross-site scripting via a raw apostrophe in URLs returned by url and self_url.

Both pass the URL through URI's canonical method, which leaves an apostrophe in the path raw and decodes the %27 that query parameter escaping produces, so an apostrophe in the request path or a parameter appears raw in the result.

An application that places the URL in a single-quoted HTML attribute or JavaScript string is open to cross-site scripting.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/851430be84c4d0f350681814e1d7718b9959f2c2.patch (`patch`)

## [CVE-2026-120650](https://tracker.security.nixos.org/suggestions/by-id/65799) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120650))

**CGI versions before 5.00 for Perl allow memory, CPU and disk exhaustion via missing or unenforced request size, parameter and upload limits**
CGI versions before 5.00 for Perl allow memory, CPU and disk exhaustion via missing or unenforced request size, parameter and upload limits.

$CGI::POST_MAX defaults to no limit, and when set is not enforced for chunked multipart bodies or for the boundary line of a multipart body without a boundary= parameter. Bodies saved as PUTDATA, POSTDATA or PATCHDATA uploads are read into memory in one go, and nothing limits the number of parameters or uploads.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/17b838dc14d2b82ae6c7e76f66ec2c3f3b08038b.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/f3febefe63fe3881d8c3ae10fa83ca8ec950b959.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/277baeb74fde7bce975a7bd0a1f98dcf1b9b2050.patch (`patch`)
- https://github.com/leejo/CGI.pm/commit/8940a74e53a41563f72813b45f99cceaaa4c92e8.patch (`patch`)

## [CVE-2026-120637](https://tracker.security.nixos.org/suggestions/by-id/65824) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120637))

**CGI versions before 5.00 for Perl take request parameters from the process command line arguments for an unrecognised REQUEST_METHOD**
CGI versions before 5.00 for Perl take request parameters from the process command line arguments for an unrecognised REQUEST_METHOD.

For a REQUEST_METHOD such as OPTIONS, CGI falls through to its offline debugging mode, which is on by default, and builds the parameters and path_info from the process's command line arguments.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/b753ff75a3bc4554c075cc37c1db605a55297029.patch (`patch`)

## [CVE-2026-120636](https://tracker.security.nixos.org/suggestions/by-id/65911) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120636))

**CGI versions before 5.00 for Perl allow open redirects and script injection via URLs built from REQUEST_URI in url and start_form**
CGI versions before 5.00 for Perl allow open redirects and script injection via URLs built from REQUEST_URI in url and start_form.

url(-absolute=>1), url(-relative=>1) and the default start_form action are built from the client-supplied REQUEST_URI without validation. The result can be protocol-relative (//evil.example), absolute-form (http://evil.example/) or contain backslashes, and url(-relative=>1) can return a javascript: URL. Links and form posts built from these URLs can go to another host.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/9405ef3909ee94991a3474167aa53b9051bd8765.patch (`patch`)

## [CVE-2026-120632](https://tracker.security.nixos.org/suggestions/by-id/66042) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120632))

**CGI versions before 5.00 for Perl allow CPU exhaustion via a backtracking regex on the XForms multipart/related Content-Type**
CGI versions before 5.00 for Perl allow CPU exhaustion via a backtracking regex on the XForms multipart/related Content-Type.

When a POST Content-Type contains multipart/related, the boundary and start parameters are extracted with an unanchored pattern that puts .+ on either side of the boundary capture, which backtracks in cubic time on a header that does not match. No request body is needed.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/1e529c7ac8d410a51b4b04ab9d6cc00d51ef33c0.patch (`patch`)

## [CVE-2026-120634](https://tracker.security.nixos.org/suggestions/by-id/65560) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120634))

**CGI::Carp versions before 5.00 for Perl leak warnings across requests in persistent environments via the warningsToBrowser buffer**
CGI::Carp versions before 5.00 for Perl leak warnings across requests in persistent environments via the warningsToBrowser buffer.

Warnings are held in a package-level buffer until warningsToBrowser writes them into the page as HTML comments, and the buffer is never cleared between requests. Under mod_perl, FastCGI or PSGI, warnings from one request are written into a later one.

Warnings that contain one user's request data can appear in the HTML sent to another user.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI/Carp.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/604a83fec105f75fe06f1a75026c4c34fd5a1f61.patch (`patch`)

## [CVE-2026-120640](https://tracker.security.nixos.org/suggestions/by-id/65914) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120640))

**CGI versions before 5.00 for Perl allow the POSTDATA, PUTDATA, PATCHDATA and XForms:Model parameters to be set from the query string or form fields**
CGI versions before 5.00 for Perl allow the POSTDATA, PUTDATA, PATCHDATA and XForms:Model parameters to be set from the query string or form fields.

CGI stores a non-form request body under POSTDATA, PUTDATA or PATCHDATA, and an XForms body under XForms:Model, but also accepts these names from the query string, a form field or a multipart part, so an application cannot tell a client-sent value from the real body.

A cross-site HTML form can post POSTDATA={"admin":true} to an endpoint that reads JSON from param('POSTDATA'), a request forgery that needs no CORS preflight.

### References

- https://metacpan.org/release/LEEJO/CGI-4.72/source/lib/CGI.pm (`technical-description`)
- https://metacpan.org/release/LEEJO/CGI-5.00/changes (`release-notes`)
- https://github.com/leejo/CGI.pm/commit/bc4022f553301014e522133ba1e1f4e49e3bef08.patch (`patch`)

## Affected packages

- `perlPackages.CGI` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CGI+in%3Atitle+-%3E+in%3Atitle))
  - 4.59@master
  - 4.59@release-26.05
- `perl5Packages.CGI` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CGI+in%3Atitle+-%3E+in%3Atitle))
  - 4.59@master
  - 4.59@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583064
