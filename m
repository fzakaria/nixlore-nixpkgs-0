From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lokinet: fix build, 0.9.13 -> 0.9.14
Date: Fri, 08 May 2026 21:09:30 +0000
Message-ID: <518187.patch.1e7a699650b4@nixpkgs.nixlore.dev>
In-Reply-To: <518187@nixpkgs.nixlore.dev>
References: <518187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518187/commits/1e7a699650b416e481d9bd2da6f2bf4970177368
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lokinet/fmt-compat.patch | 152 +++++++++++++++++++++++
 pkgs/by-name/lo/lokinet/package.nix      |  10 +-
 2 files changed, 156 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/lo/lokinet/fmt-compat.patch

diff --git a/pkgs/by-name/lo/lokinet/fmt-compat.patch b/pkgs/by-name/lo/lokinet/fmt-compat.patch
new file mode 100644
index 000000000000..0f97460a2a9b
--- /dev/null
+++ b/pkgs/by-name/lo/lokinet/fmt-compat.patch
@@ -0,0 +1,152 @@
+--- a/llarp/util/aligned.hpp
++++ b/llarp/util/aligned.hpp
+@@ -319,7 +319,7 @@
+   {
+     template <typename FormatContext>
+     auto
+-    format(const T& val, FormatContext& ctx)
++    format(const T& val, FormatContext& ctx) const
+     {
+       auto it = oxenc::hex_encoder{val.begin(), val.end()};
+       return std::copy(it, it.end(), ctx.out());
+--- a/external/oxen-mq/oxenmq/fmt.h
++++ b/external/oxen-mq/oxenmq/fmt.h
+@@ -7,21 +7,21 @@
+
+ template <>
+ struct fmt::formatter<oxenmq::AuthLevel> : fmt::formatter<std::string> {
+-  auto format(oxenmq::AuthLevel v, format_context& ctx) {
++  auto format(oxenmq::AuthLevel v, format_context& ctx) const {
+     return formatter<std::string>::format(
+         fmt::format("{}", to_string(v)), ctx);
+   }
+ };
+ template <>
+ struct fmt::formatter<oxenmq::ConnectionID> : fmt::formatter<std::string> {
+-  auto format(oxenmq::ConnectionID conn, format_context& ctx) {
++  auto format(oxenmq::ConnectionID conn, format_context& ctx) const {
+     return formatter<std::string>::format(
+         fmt::format("{}", conn.to_string()), ctx);
+   }
+ };
+ template <>
+ struct fmt::formatter<oxenmq::address> : fmt::formatter<std::string> {
+-  auto format(oxenmq::address addr, format_context& ctx) {
++  auto format(oxenmq::address addr, format_context& ctx) const {
+     return formatter<std::string>::format(
+         fmt::format("{}", addr.full_address()), ctx);
+   }
+--- a/external/oxen-logging/include/oxen/log/color.hpp
++++ b/external/oxen-logging/include/oxen/log/color.hpp
+@@ -30,7 +30,7 @@
+     constexpr auto parse(format_parse_context& ctx) { return ctx.begin(); }
+
+     template <typename FormatContext>
+-    auto format(const oxen::log::detail::text_style_wrapper<T...>& f, FormatContext& ctx) {
++    auto format(const oxen::log::detail::text_style_wrapper<T...>& f, FormatContext& ctx) const {
+         auto out = ctx.out();
+         return std::apply(
+                 [&](const auto&... args) { return fmt::format_to(out, f.sty, f.fmt, args...); },
+--- a/llarp/util/str.hpp
++++ b/llarp/util/str.hpp
+@@ -101,7 +101,14 @@
+   std::string
+   join(std::string_view delimiter, It begin, It end)
+   {
+-    return fmt::format("{}", fmt::join(delimiter, begin, end));
++    std::string s;
++    for (auto it = begin; it != end; ++it)
++    {
++      if (it != begin)
++        s += delimiter;
++      s += fmt::format("{}", *it);
++    }
++    return s;
+   }
+
+   /// Wrapper around the above that takes a container and passes c.begin(), c.end() to the above.
+--- a/llarp/net/interface_info.cpp
++++ b/llarp/net/interface_info.cpp
+@@ -1,4 +1,5 @@
+ #include "interface_info.hpp"
++#include <llarp/util/str.hpp>
+
+ namespace llarp::net
+ {
+@@ -9,7 +10,7 @@
+         "{}[i={}; addrs={}; gw={}]",
+         name,
+         index,
+-        fmt::join(addrs, ","),
++        llarp::join(",", addrs),
+         gateway ? net::ToString(*gateway) : "none");
+   }
+ }  // namespace llarp::net
+--- a/llarp/service/intro_set.cpp
++++ b/llarp/service/intro_set.cpp
+@@ -1,4 +1,5 @@
+ #include "intro_set.hpp"
++#include <llarp/util/str.hpp>
+ #include <llarp/crypto/crypto.hpp>
+ #include <llarp/path/path.hpp>
+
+@@ -425,7 +426,7 @@
+     return fmt::format(
+         "[IntroSet addressKeys={} intros={{{}}} sntrupKey={} topic={} signedAt={} v={} sig={}]",
+         addressKeys,
+-        fmt::format("{}", fmt::join(intros, ",")),
++        fmt::format("{}", llarp::join(",", intros)),
+         sntrupKey,
+         topic,
+         timestampSignedAt.count(),
+--- a/llarp/router_contact.cpp
++++ b/llarp/router_contact.cpp
+@@ -1,4 +1,5 @@
+ #include "router_contact.hpp"
++#include <llarp/util/str.hpp>
+
+ #include "constants/version.hpp"
+ #include "crypto/crypto.hpp"
+@@ -604,7 +605,7 @@
+         last_updated.count(),
+         netID,
+         version,
+-        fmt::format("{}", fmt::join(addrs, ",")),
++        fmt::format("{}", llarp::join(",", addrs)),
+         enckey,
+         signature);
+   }
+--- a/llarp/dns/message.cpp
++++ b/llarp/dns/message.cpp
+@@ -1,4 +1,5 @@
+ #include "message.hpp"
++#include <llarp/util/str.hpp>
+ #include <oxenc/endian.h>
+
+ #include "dns.hpp"
+@@ -412,10 +413,10 @@
+           "additional={{{}}}]",
+           hdr_id,
+           hdr_fields,
+-          fmt::format("{}", fmt::join(questions, ",")),
+-          fmt::format("{}", fmt::join(answers, ",")),
+-          fmt::format("{}", fmt::join(authorities, ",")),
+-          fmt::format("{}", fmt::join(additional, ",")));
++          fmt::format("{}", llarp::join(",", questions)),
++          fmt::format("{}", llarp::join(",", answers)),
++          fmt::format("{}", llarp::join(",", authorities)),
++          fmt::format("{}", llarp::join(",", additional)));
+     }
+
+     std::optional<Message>
+--- a/llarp/router/router.cpp
++++ b/llarp/router/router.cpp
+@@ -879,7 +879,7 @@
+   {
+     std::string status;
+     auto out = std::back_inserter(status);
+-    fmt::format_to(out, "v{}", fmt::join(llarp::VERSION, "."));
++    fmt::format_to(out, "v{}.{}.{}", llarp::VERSION[0], llarp::VERSION[1], llarp::VERSION[2]);
+     if (IsServiceNode())
+     {
+       fmt::format_to(
diff --git a/pkgs/by-name/lo/lokinet/package.nix b/pkgs/by-name/lo/lokinet/package.nix
index 84b2008f4eef..14698425be64 100644
--- a/pkgs/by-name/lo/lokinet/package.nix
+++ b/pkgs/by-name/lo/lokinet/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "lokinet";
-  version = "0.9.13";
+  version = "0.9.14";
 
   src = fetchFromGitHub {
     owner = "oxen-io";
     repo = "lokinet";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-6TVMuT4O8zJj97873BTsR1PJU8NaBgYr/nBkc/EfQuQ=";
+    hash = "sha256-Gmc3h3J19tn2UMvhHApoKsUwbBnudmkLA+9EhC1NDqs=";
   };
 
   patches = [
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
       url = "https://github.com/oxen-io/lokinet/commit/89c5c73be48788ba14a55cb6d82d57208b487eaf.patch";
       hash = "sha256-yCy4WXs6p67TMe4uPNAuQyJvtP3IbpJS81AeomNu9lU=";
     })
+    # Fix fmt/spdlog compatibility
+    ./fmt-compat.patch
   ];
 
   nativeBuildInputs = [
@@ -61,10 +63,6 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    # Upstream has received reports of incompatibilities with fmt, and other
-    # dependencies, see: https://github.com/oxen-io/lokinet/issues/2200.
-    # But our version of spdlog doesn't support fmt_9
-    broken = true;
     description = "Anonymous, decentralized and IP based overlay network for the internet";
     homepage = "https://lokinet.org/";
     changelog = "https://github.com/oxen-io/lokinet/releases/tag/v${version}";
