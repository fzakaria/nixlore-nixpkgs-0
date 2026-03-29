From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-workspace: more fontconfig fixes
Date: Sun, 29 Mar 2026 10:19:06 +0000
Message-ID: <504653.patch.87a235cd0d5a@nixpkgs.nixlore.dev>
In-Reply-To: <504653@nixpkgs.nixlore.dev>
References: <504653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504653/commits/87a235cd0d5a3c0c0ea378847b15ede8619e87e3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fontconfig is bad and we should all feel bad.
---
 .../plasma/plasma-workspace/fontconfig.patch  | 56 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/plasma-workspace/fontconfig.patch b/pkgs/kde/plasma/plasma-workspace/fontconfig.patch
index 8b6f6cfb3b0c..8d5fa1161d86 100644
--- a/pkgs/kde/plasma/plasma-workspace/fontconfig.patch
+++ b/pkgs/kde/plasma/plasma-workspace/fontconfig.patch
@@ -1,5 +1,5 @@
 diff --git a/kcms/fonts/kxftconfig.cpp b/kcms/fonts/kxftconfig.cpp
-index b67d885de7..d5c469687a 100644
+index b67d885de7..29cc3a00d8 100644
 --- a/kcms/fonts/kxftconfig.cpp
 +++ b/kcms/fonts/kxftconfig.cpp
 @@ -310,6 +310,10 @@ bool KXftConfig::apply()
@@ -13,3 +13,57 @@ index b67d885de7..d5c469687a 100644
              FcAtomic *atomic = FcAtomicCreate((const unsigned char *)(QFile::encodeName(m_file).data()));
  
              ok = false;
+@@ -618,7 +622,7 @@ void KXftConfig::readContents()
+                 }
+             }
+         } else if (childNodesCount == 3) { // CPD: Is target "font" or "pattern" ????
+-            if (u"font" != e.attribute(u"target"_s)) {
++            if (u"font" != e.attribute(u"target"_s) && u"pattern" != e.attribute(u"target"_s)) {
+                 break;
+             }
+ 
+@@ -692,7 +696,7 @@ void KXftConfig::applySubPixelType()
+         QDomElement editNode = m_doc.createElement(u"edit"_s);
+         QDomText typeText = m_doc.createTextNode(toStr(m_subPixel.type));
+ 
+-        matchNode.setAttribute(u"target"_s, u"font"_s);
++        matchNode.setAttribute(u"target"_s, u"pattern"_s);
+         editNode.setAttribute(u"mode"_s, u"assign"_s);
+         editNode.setAttribute(u"name"_s, u"rgba"_s);
+         editNode.appendChild(typeNode);
+@@ -724,7 +728,7 @@ void KXftConfig::applyHintStyle()
+         QDomElement matchNode = m_doc.createElement(u"match"_s), typeNode = m_doc.createElement(u"const"_s), editNode = m_doc.createElement(u"edit"_s);
+         QDomText typeText = m_doc.createTextNode(toStr(m_hint.style));
+ 
+-        matchNode.setAttribute(u"target"_s, u"font"_s);
++        matchNode.setAttribute(u"target"_s, u"pattern"_s);
+         editNode.setAttribute(u"mode"_s, u"assign"_s);
+         editNode.setAttribute(u"name"_s, u"hintstyle"_s);
+         editNode.appendChild(typeNode);
+@@ -744,7 +748,7 @@ void KXftConfig::applyHinting()
+     QDomElement matchNode = m_doc.createElement(u"match"_s), typeNode = m_doc.createElement(u"bool"_s), editNode = m_doc.createElement(u"edit"_s);
+     QDomText typeText = m_doc.createTextNode(m_hinting.set ? u"true"_s : u"false"_s);
+ 
+-    matchNode.setAttribute(u"target"_s, u"font"_s);
++    matchNode.setAttribute(u"target"_s, u"pattern"_s);
+     editNode.setAttribute(u"mode"_s, u"assign"_s);
+     editNode.setAttribute(u"name"_s, u"hinting"_s);
+     editNode.appendChild(typeNode);
+@@ -778,7 +782,7 @@ void KXftConfig::applyExcludeRange(bool pixel)
+                     boolNode = m_doc.createElement(u"bool"_s);
+         QDomText fromText = m_doc.createTextNode(fromString), toText = m_doc.createTextNode(toString), boolText = m_doc.createTextNode(u"false"_s);
+ 
+-        matchNode.setAttribute(u"target"_s, u"font"_s); // CPD: Is target "font" or "pattern" ????
++        matchNode.setAttribute(u"target"_s, u"pattern"_s); // CPD: Is target "font" or "pattern" ????
+         fromTestNode.setAttribute(u"qual"_s, u"any"_s);
+         fromTestNode.setAttribute(u"name"_s, pixel ? u"pixelsize"_s : u"size"_s);
+         fromTestNode.setAttribute(u"compare"_s, u"more_eq"_s);
+@@ -840,7 +844,7 @@ void KXftConfig::applyAntiAliasing()
+         QDomElement editNode = m_doc.createElement(u"edit"_s);
+         QDomText typeText = m_doc.createTextNode(m_antiAliasing.state == AntiAliasing::Enabled ? u"true"_s : u"false"_s);
+ 
+-        matchNode.setAttribute(u"target"_s, u"font"_s);
++        matchNode.setAttribute(u"target"_s, u"pattern"_s);
+         editNode.setAttribute(u"mode"_s, u"assign"_s);
+         editNode.setAttribute(u"name"_s, u"antialias"_s);
+         editNode.appendChild(typeNode);
