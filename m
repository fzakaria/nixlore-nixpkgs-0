From: "whoomee" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: remove AnchorJS dependency
Date: Wed, 25 Feb 2026 20:47:50 +0000
Message-ID: <494150.patch.979dfcb2ab32@nixpkgs.nixlore.dev>
In-Reply-To: <494150@nixpkgs.nixlore.dev>
References: <494150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494150/commits/979dfcb2ab32d85ef828ed983252891d077fb25b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While investigating why Firefox performs poorly while loading the
nixpkgs manual, I found that AnchorJS is a major culprit because it
inserts HTML during runtime next to every single heading in the
document in order to generate anchor links.

Instead, we can simply generate those anchor links ourselves in
nixos-render-docs. In my testing, this makes opening the manual much
quicker.
---
 doc/anchor-use.js                             |  5 ----
 doc/anchor.min.js                             |  9 -------
 doc/doc-support/package.nix                   |  6 +----
 doc/style.css                                 | 27 +++++++++++++++++++
 nixos/doc/manual/default.nix                  |  4 ---
 .../src/nixos_render_docs/html.py             | 15 +++++++++--
 6 files changed, 41 insertions(+), 25 deletions(-)
 delete mode 100644 doc/anchor-use.js
 delete mode 100644 doc/anchor.min.js

diff --git a/doc/anchor-use.js b/doc/anchor-use.js
deleted file mode 100644
index 20693ba01c8a..000000000000
--- a/doc/anchor-use.js
+++ /dev/null
@@ -1,5 +0,0 @@
-document.addEventListener('DOMContentLoaded', () => {
-  anchors.add(
-    'h1[id]:not(div.note h1, div.warning h1, div.tip h1, div.caution h1, div.important h1), h2[id]:not(div.note h2, div.warning h2, div.tip h2, div.caution h2, div.important h2), h3[id]:not(div.note h3, div.warning h3, div.tip h3, div.caution h3, div.important h3), h4[id]:not(div.note h4, div.warning h4, div.tip h4, div.caution h4, div.important h4), h5[id]:not(div.note h5, div.warning h5, div.tip h5, div.caution h5, div.important h5), h6[id]:not(div.note h6, div.warning h6, div.tip h6, div.caution h6, div.important h6)',
-  )
-})
diff --git a/doc/anchor.min.js b/doc/anchor.min.js
deleted file mode 100644
index 00f80c058f6d..000000000000
--- a/doc/anchor.min.js
+++ /dev/null
@@ -1,9 +0,0 @@
-// @license magnet:?xt=urn:btih:d3d9a9a6595521f9666a5e94cc830dab83b65699&dn=expat.txt Expat
-//
-// AnchorJS - v5.0.0 - 2023-01-18
-// https://www.bryanbraun.com/anchorjs/
-// Copyright (c) 2023 Bryan Braun; Licensed MIT
-//
-// @license magnet:?xt=urn:btih:d3d9a9a6595521f9666a5e94cc830dab83b65699&dn=expat.txt Expat
-!function(A,e){"use strict";"function"==typeof define&&define.amd?define([],e):"object"==typeof module&&module.exports?module.exports=e():(A.AnchorJS=e(),A.anchors=new A.AnchorJS)}(globalThis,function(){"use strict";return function(A){function u(A){A.icon=Object.prototype.hasOwnProperty.call(A,"icon")?A.icon:"",A.visible=Object.prototype.hasOwnProperty.call(A,"visible")?A.visible:"hover",A.placement=Object.prototype.hasOwnProperty.call(A,"placement")?A.placement:"right",A.ariaLabel=Object.prototype.hasOwnProperty.call(A,"ariaLabel")?A.ariaLabel:"Anchor",A.class=Object.prototype.hasOwnProperty.call(A,"class")?A.class:"",A.base=Object.prototype.hasOwnProperty.call(A,"base")?A.base:"",A.truncate=Object.prototype.hasOwnProperty.call(A,"truncate")?Math.floor(A.truncate):64,A.titleText=Object.prototype.hasOwnProperty.call(A,"titleText")?A.titleText:""}function d(A){var e;if("string"==typeof A||A instanceof String)e=[].slice.call(document.querySelectorAll(A));else{if(!(Array.isArray(A)||A instanceof NodeList))throw new TypeError("The selector provided to AnchorJS was invalid.");e=[].slice.call(A)}return e}this.options=A||{},this.elements=[],u(this.options),this.add=function(A){var e,t,o,i,n,s,a,r,l,c,h,p=[];if(u(this.options),0!==(e=d(A=A||"h2, h3, h4, h5, h6")).length){for(null===document.head.querySelector("style.anchorjs")&&((A=document.createElement("style")).className="anchorjs",A.appendChild(document.createTextNode("")),void 0===(h=document.head.querySelector('[rel="stylesheet"],style'))?document.head.appendChild(A):document.head.insertBefore(A,h),A.sheet.insertRule(".anchorjs-link{opacity:0;text-decoration:none;-webkit-font-smoothing:antialiased;-moz-osx-font-smoothing:grayscale}",A.sheet.cssRules.length),A.sheet.insertRule(":hover>.anchorjs-link,.anchorjs-link:focus{opacity:1}",A.sheet.cssRules.length),A.sheet.insertRule("[data-anchorjs-icon]::after{content:attr(data-anchorjs-icon)}",A.sheet.cssRules.length),A.sheet.insertRule('@font-face{font-family:anchorjs-icons;src:url(data:n/a;base64,AAEAAAALAIAAAwAwT1MvMg8yG2cAAAE4AAAAYGNtYXDp3gC3AAABpAAAAExnYXNwAAAAEAAAA9wAAAAIZ2x5ZlQCcfwAAAH4AAABCGhlYWQHFvHyAAAAvAAAADZoaGVhBnACFwAAAPQAAAAkaG10eASAADEAAAGYAAAADGxvY2EACACEAAAB8AAAAAhtYXhwAAYAVwAAARgAAAAgbmFtZQGOH9cAAAMAAAAAunBvc3QAAwAAAAADvAAAACAAAQAAAAEAAHzE2p9fDzz1AAkEAAAAAADRecUWAAAAANQA6R8AAAAAAoACwAAAAAgAAgAAAAAAAAABAAADwP/AAAACgAAA/9MCrQABAAAAAAAAAAAAAAAAAAAAAwABAAAAAwBVAAIAAAAAAAIAAAAAAAAAAAAAAAAAAAAAAAMCQAGQAAUAAAKZAswAAACPApkCzAAAAesAMwEJAAAAAAAAAAAAAAAAAAAAARAAAAAAAAAAAAAAAAAAAAAAQAAg//0DwP/AAEADwABAAAAAAQAAAAAAAAAAAAAAIAAAAAAAAAIAAAACgAAxAAAAAwAAAAMAAAAcAAEAAwAAABwAAwABAAAAHAAEADAAAAAIAAgAAgAAACDpy//9//8AAAAg6cv//f///+EWNwADAAEAAAAAAAAAAAAAAAAACACEAAEAAAAAAAAAAAAAAAAxAAACAAQARAKAAsAAKwBUAAABIiYnJjQ3NzY2MzIWFxYUBwcGIicmNDc3NjQnJiYjIgYHBwYUFxYUBwYGIwciJicmNDc3NjIXFhQHBwYUFxYWMzI2Nzc2NCcmNDc2MhcWFAcHBgYjARQGDAUtLXoWOR8fORYtLTgKGwoKCjgaGg0gEhIgDXoaGgkJBQwHdR85Fi0tOAobCgoKOBoaDSASEiANehoaCQkKGwotLXoWOR8BMwUFLYEuehYXFxYugC44CQkKGwo4GkoaDQ0NDXoaShoKGwoFBe8XFi6ALjgJCQobCjgaShoNDQ0NehpKGgobCgoKLYEuehYXAAAADACWAAEAAAAAAAEACAAAAAEAAAAAAAIAAwAIAAEAAAAAAAMACAAAAAEAAAAAAAQACAAAAAEAAAAAAAUAAQALAAEAAAAAAAYACAAAAAMAAQQJAAEAEAAMAAMAAQQJAAIABgAcAAMAAQQJAAMAEAAMAAMAAQQJAAQAEAAMAAMAAQQJAAUAAgAiAAMAAQQJAAYAEAAMYW5jaG9yanM0MDBAAGEAbgBjAGgAbwByAGoAcwA0ADAAMABAAAAAAwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABAAH//wAP) format("truetype")}',A.sheet.cssRules.length)),h=document.querySelectorAll("[id]"),t=[].map.call(h,function(A){return A.id}),i=0;i<e.length;i++)if(this.hasAnchorJSLink(e[i]))p.push(i);else{if(e[i].hasAttribute("id"))o=e[i].getAttribute("id");else if(e[i].hasAttribute("data-anchor-id"))o=e[i].getAttribute("data-anchor-id");else{for(r=a=this.urlify(e[i].textContent),s=0;n=t.indexOf(r=void 0!==n?a+"-"+s:r),s+=1,-1!==n;);n=void 0,t.push(r),e[i].setAttribute("id",r),o=r}(l=document.createElement("a")).className="anchorjs-link "+this.options.class,l.setAttribute("aria-label",this.options.ariaLabel),l.setAttribute("data-anchorjs-icon",this.options.icon),this.options.titleText&&(l.title=this.options.titleText),c=document.querySelector("base")?window.location.pathname+window.location.search:"",c=this.options.base||c,l.href=c+"#"+o,"always"===this.options.visible&&(l.style.opacity="1"),""===this.options.icon&&(l.style.font="1em/1 anchorjs-icons","left"===this.options.placement)&&(l.style.lineHeight="inherit"),"left"===this.options.placement?(l.style.position="absolute",l.style.marginLeft="-1.25em",l.style.paddingRight=".25em",l.style.paddingLeft=".25em",e[i].insertBefore(l,e[i].firstChild)):(l.style.marginLeft=".1875em",l.style.paddingRight=".1875em",l.style.paddingLeft=".1875em",e[i].appendChild(l))}for(i=0;i<p.length;i++)e.splice(p[i]-i,1);this.elements=this.elements.concat(e)}return this},this.remove=function(A){for(var e,t,o=d(A),i=0;i<o.length;i++)(t=o[i].querySelector(".anchorjs-link"))&&(-1!==(e=this.elements.indexOf(o[i]))&&this.elements.splice(e,1),o[i].removeChild(t));return this},this.removeAll=function(){this.remove(this.elements)},this.urlify=function(A){var e=document.createElement("textarea");return e.innerHTML=A,A=e.value,this.options.truncate||u(this.options),A.trim().replace(/'/gi,"").replace(/[& +$,:;=?@"#{}|^~[`%!'<>\]./()*\\\n\t\b\v\u00A0]/g,"-").replace(/-{2,}/g,"-").substring(0,this.options.truncate).replace(/^-+|-+$/gm,"").toLowerCase()},this.hasAnchorJSLink=function(A){var e=A.firstChild&&-1<(" "+A.firstChild.className+" ").indexOf(" anchorjs-link "),A=A.lastChild&&-1<(" "+A.lastChild.className+" ").indexOf(" anchorjs-link ");return e||A||!1}}});
-// @license-end
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 7a0993cfcea5..3044615eef70 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -69,8 +69,6 @@ stdenvNoCC.mkDerivation (
         || lib.elem path (
           map toString [
             ../style.css
-            ../anchor-use.js
-            ../anchor.min.js
             ../manpage-urls.json
             ../redirects.json
             ../nav.json
@@ -105,7 +103,7 @@ stdenvNoCC.mkDerivation (
         ${documentation-highlighter}/mono-blue.css \
         ${documentation-highlighter}/loader.js
 
-      cp -t out ./style.css ./anchor.min.js ./anchor-use.js
+      cp -t out ./style.css
 
       nixos-render-docs manual html \
         --manpage-urls ./manpage-urls.json \
@@ -115,8 +113,6 @@ stdenvNoCC.mkDerivation (
         --stylesheet highlightjs/mono-blue.css \
         --script ./highlightjs/highlight.pack.js \
         --script ./highlightjs/loader.js \
-        --script ./anchor.min.js \
-        --script ./anchor-use.js \
         --sidebar-depth 3 \
         --experimental-config ./nav.json \
         --header ${./header.html}\
diff --git a/doc/style.css b/doc/style.css
index 042c3f42de82..8f72caf16871 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -231,6 +231,33 @@ h6 {
   font-size: 1.425rem;
 }
 
+a.anchor-link {
+  /* biome-ignore lint/a11y/useGenericFontNames: substituting anchorjs-icons does not make sense */
+  font: 1em / 1 anchorjs-icons;
+
+  margin-left: 0.1875em;
+  padding-right: 0.1875em;
+  padding-left: 0.1875em;
+
+  opacity: 0;
+  text-decoration: none;
+}
+
+:hover > a.anchor-link,
+a.anchor-link:focus {
+  opacity: 1;
+}
+
+[data-anchorjs-icon]::after {
+  content: attr(data-anchorjs-icon);
+}
+
+@font-face {
+  font-family: anchorjs-icons;
+  src: url(data:font/truetype;charset=utf-8;base64,AAEAAAALAIAAAwAwT1MvMg8yG2cAAAE4AAAAYGNtYXDp3gC3AAABpAAAAExnYXNwAAAAEAAAA9wAAAAIZ2x5ZlQCcfwAAAH4AAABCGhlYWQHFvHyAAAAvAAAADZoaGVhBnACFwAAAPQAAAAkaG10eASAADEAAAGYAAAADGxvY2EACACEAAAB8AAAAAhtYXhwAAYAVwAAARgAAAAgbmFtZQGOH9cAAAMAAAAAunBvc3QAAwAAAAADvAAAACAAAQAAAAEAAHzE2p9fDzz1AAkEAAAAAADRecUWAAAAANQA6R8AAAAAAoACwAAAAAgAAgAAAAAAAAABAAADwP/AAAACgAAA/9MCrQABAAAAAAAAAAAAAAAAAAAAAwABAAAAAwBVAAIAAAAAAAIAAAAAAAAAAAAAAAAAAAAAAAMCQAGQAAUAAAKZAswAAACPApkCzAAAAesAMwEJAAAAAAAAAAAAAAAAAAAAARAAAAAAAAAAAAAAAAAAAAAAQAAg//0DwP/AAEADwABAAAAAAQAAAAAAAAAAAAAAIAAAAAAAAAIAAAACgAAxAAAAAwAAAAMAAAAcAAEAAwAAABwAAwABAAAAHAAEADAAAAAIAAgAAgAAACDpy//9//8AAAAg6cv//f///+EWNwADAAEAAAAAAAAAAAAAAAAACACEAAEAAAAAAAAAAAAAAAAxAAACAAQARAKAAsAAKwBUAAABIiYnJjQ3NzY2MzIWFxYUBwcGIicmNDc3NjQnJiYjIgYHBwYUFxYUBwYGIwciJicmNDc3NjIXFhQHBwYUFxYWMzI2Nzc2NCcmNDc2MhcWFAcHBgYjARQGDAUtLXoWOR8fORYtLTgKGwoKCjgaGg0gEhIgDXoaGgkJBQwHdR85Fi0tOAobCgoKOBoaDSASEiANehoaCQkKGwotLXoWOR8BMwUFLYEuehYXFxYugC44CQkKGwo4GkoaDQ0NDXoaShoKGwoFBe8XFi6ALjgJCQobCjgaShoNDQ0NehpKGgobCgoKLYEuehYXAAAADACWAAEAAAAAAAEACAAAAAEAAAAAAAIAAwAIAAEAAAAAAAMACAAAAAEAAAAAAAQACAAAAAEAAAAAAAUAAQALAAEAAAAAAAYACAAAAAMAAQQJAAEAEAAMAAMAAQQJAAIABgAcAAMAAQQJAAMAEAAMAAMAAQQJAAQAEAAMAAMAAQQJAAUAAgAiAAMAAQQJAAYAEAAMYW5jaG9yanM0MDBAAGEAbgBjAGgAbwByAGoAcwA0ADAAMABAAAAAAwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABAAH//wAP)
+    format("truetype");
+}
+
 strong {
   font-weight: bold;
 }
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 78f44ad9ad74..3f20dfaef71c 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -183,8 +183,6 @@ rec {
         mkdir -p $dst
 
         cp ${../../../doc/style.css} $dst/style.css
-        cp ${../../../doc/anchor.min.js} $dst/anchor.min.js
-        cp ${../../../doc/anchor-use.js} $dst/anchor-use.js
 
         cp -r ${pkgs.documentation-highlighter} $dst/highlightjs
 
@@ -199,8 +197,6 @@ rec {
           --stylesheet highlightjs/mono-blue.css \
           --script ./highlightjs/highlight.pack.js \
           --script ./highlightjs/loader.js \
-          --script ./anchor.min.js \
-          --script ./anchor-use.js \
           --sidebar-depth 2 \
           --header ${./header.html}\
           --no-navheader \
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
index 5944431d4680..ad7f52315bd5 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/html.py
@@ -19,6 +19,8 @@ class Heading(NamedTuple):
     # elsewhere or still needs closing.
     partintro_closed: bool
 
+    anchor_id: str | None
+
 _bullet_list_styles = [ 'disc', 'circle', 'square' ]
 _ordered_list_styles = [ '1', 'a', 'i', 'A', 'I' ]
 
@@ -178,11 +180,14 @@ class HTMLRenderer(Renderer):
         htag, hstyle = self._make_hN(hlevel)
         if hstyle:
             hstyle = f'style="{escape(hstyle, True)}"'
+        anchor_id = None
         if anchor := cast(str, token.attrs.get('id', '')):
-            anchor = f'id="{escape(anchor, True)}"'
+            anchor_id = escape(anchor, True)
+            anchor = f'id="{anchor_id}"'
+
         result = self._close_headings(hlevel)
         tag = self._heading_tag(token, tokens, i)
-        self._headings.append(Heading(tag, hlevel, htag, tag != 'part'))
+        self._headings.append(Heading(tag, hlevel, htag, tag != 'part', anchor_id))
         return (
             f'{result}'
             f'<div class="{tag}">'
@@ -193,7 +198,13 @@ class HTMLRenderer(Renderer):
         )
     def heading_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         heading = self._headings[-1]
+
+        anchor_link = ''
+        if heading.anchor_id is not None:
+            anchor_link = f'<a class="anchor-link" aria-label="Anchor" href="#{heading.anchor_id}" data-anchorjs-icon="&#xE9CB;"></a>'
+
         result = (
+            f'     {anchor_link}'
             f'   </{heading.html_tag}>'
             f'  </div>'
             f' </div>'
