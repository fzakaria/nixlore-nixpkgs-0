From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsRocm.whisper-cpp
Date: Sun, 08 Mar 2026 01:34:33 +0000
Message-ID: <497745.c4017902302@nixpkgs.nixlore.dev>
In-Reply-To: <497745@nixpkgs.nixlore.dev>
References: <497745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497745#issuecomment-4017902302
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aviallon I added -j1.

no new outputs after 5 min

```
whisper-cpp> /build/source/examples/json.hpp:24387:58: warning: identifier '_json_pointer' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
whisper-cpp>  24387 |     using nlohmann::literals::json_literals::operator "" _json_pointer; //NOLINT(misc-unused-using-decls,google-global-names-in-headers)
whisper-cpp>        |                                              ~~~~~~~~~~~~^~~~~~~~~~~~~
whisper-cpp>        |                                              operator""_json_pointer
whisper-cpp> 4 warnings generated when compiling for gfx906.
whisper-cpp> In file included from /build/source/examples/lsp/lsp.cpp:4:
whisper-cpp> /build/source/examples/json.hpp:24314:35: warning: identifier '_json' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
whisper-cpp>  24314 | inline nlohmann::json operator "" _json(const char* s, std::size_t n)
whisper-cpp>        |                       ~~~~~~~~~~~~^~~~~
whisper-cpp>        |                       operator""_json
whisper-cpp> /build/source/examples/json.hpp:24322:49: warning: identifier '_json_pointer' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
whisper-cpp>  24322 | inline nlohmann::json::json_pointer operator "" _json_pointer(const char* s, std::size_t n)
whisper-cpp>        |                                     ~~~~~~~~~~~~^~~~~~~~~~~~~
whisper-cpp>        |                                     operator""_json_pointer
whisper-cpp> /build/source/examples/json.hpp:24386:58: warning: identifier '_json' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
whisper-cpp>  24386 |     using nlohmann::literals::json_literals::operator "" _json; // NOLINT(misc-unused-using-decls,google-global-names-in-headers)
whisper-cpp>        |                                              ~~~~~~~~~~~~^~~~~
whisper-cpp>        |                                              operator""_json
whisper-cpp> /build/source/examples/json.hpp:24387:58: warning: identifier '_json_pointer' preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
whisper-cpp>  24387 |     using nlohmann::literals::json_literals::operator "" _json_pointer; //NOLINT(misc-unused-using-decls,google-global-names-in-headers)
whisper-cpp>        |                                              ~~~~~~~~~~~~^~~~~~~~~~~~~
whisper-cpp>        |                                              operator""_json_pointer
whisper-cpp> 4 warnings generated when compiling for host.
┏━ Dependency Graph showing 1 of 6 roots:
┃          ┌─ ⏸ unit-polkit.service waiting for 1 ⏵
┃       ┌─ ⏸ system-units
┃       │              ┌─ ⏸ ffmpeg-full-8.0.1-hardened waiting for 1 ⏵
┃       │              │     ┌─ ⏸ dependency-paths.patch waiting for 1 ⏵
┃       │              │     │  ┌─ ⏵ whisper-cpp-1.8.3 (buildPhase) ⏱ 30m9s
┃       │              │     ├─ ⏸ ffmpeg-full-8.0.1
┃       │              │  ┌─ ⏸ kdenlive-25.12.3
```
