From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.plasma-pa
Date: Fri, 25 Sep 2026 21:12:37 +0000
Message-ID: <566869.c5839695529@nixpkgs.nixlore.dev>
In-Reply-To: <566869@nixpkgs.nixlore.dev>
References: <566869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566869#issuecomment-5839695529
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

difference is in the generated intermediate `applet/.rcc/qmlcache/org.kde.plasma.volume_KDEDProxy_qml.cpp`
```diff
244,293c244
< extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[] = {
< { 2, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
<     struct { QV4::ExecutableCompilationUnit *compilationUnit; } c { contextUnit };
<     const auto *aotContext = &c;
<     Q_UNUSED(aotContext);
<     argTypes[0] = QMetaType::fromType<QObject *>();
< }, 
<     [](const QQmlPrivate::AOTCompiledContext *aotContext, void **argv) {
< Q_UNUSED(aotContext)
< Q_UNUSED(argv)
< // expression for proxy at line 14, column 9
< struct Storage : QQmlPrivate::AOTTrackedLocalsStorage {
< Storage(const QQmlPrivate::AOTCompiledContext *ctxt, void **a)   : aotContext(ctxt), argv(a) {}
< void markObjects(QV4::MarkStack *markStack) const final {    Q_UNUSED(markStack);
<     aotContext->mark(v2_0, markStack);
< }
< const QQmlPrivate::AOTCompiledContext *aotContext;
< void **argv;
< QObject *v2_0 = nullptr;
< };
< Storage s(aotContext, argv);
< aotContext->setLocals(&s);
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< while (!aotContext->loadContextIdLookup(3, &s.v2_0)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(2);
< #endif
< aotContext->initLoadContextIdLookup(3);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<QObject * *>(argv[0]) = nullptr;
< }
< return;
< }
< }
< {
< }
< {
< }
< // generate_Ret
< if (argv[0]) {
<     *static_cast<QObject * *>(argv[0]) = s.v2_0;
< }
< return;
< }
<  },{ 0, 0, nullptr, nullptr }};
---
> extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[] = { { 0, 0, nullptr, nullptr } };
```
