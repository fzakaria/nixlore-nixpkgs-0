From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.plasma-keyboard
Date: Sat, 26 Sep 2026 07:36:20 +0000
Message-ID: <566885.c5844308469@nixpkgs.nixlore.dev>
In-Reply-To: <566885@nixpkgs.nixlore.dev>
References: <566885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566885#issuecomment-5844308469
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the difference is in `src/styles/.rcc/qmlcache/breezestyle_breeze_style_qml.cpp`:
```diff
12401,12598d12400
<  },{ 5, 0, [](QV4::ExecutableCompilationUnit *contextUnit, QMetaType *argTypes) {
<     struct { QV4::ExecutableCompilationUnit *compilationUnit; } c { contextUnit };
<     const auto *aotContext = &c;
<     Q_UNUSED(aotContext);
<     argTypes[0] = QMetaType::fromType<double>();
< }, 
<     [](const QQmlPrivate::AOTCompiledContext *aotContext, void **argv) {
< Q_UNUSED(aotContext)
< Q_UNUSED(argv)
< // expression for aspectRatio at line 57, column 5
< struct Storage : QQmlPrivate::AOTTrackedLocalsStorage {
< Storage(const QQmlPrivate::AOTCompiledContext *ctxt, void **a)   : aotContext(ctxt), argv(a) {}
< void markObjects(QV4::MarkStack *markStack) const final {    Q_UNUSED(markStack);
<     aotContext->mark(v2_16, markStack);
<     aotContext->mark(v2_4, markStack);
< }
< const QQmlPrivate::AOTCompiledContext *aotContext;
< void **argv;
< QObject *v2_16 = nullptr;
< QObject *v2_4 = nullptr;
< bool v2_18;
< double v2_10;
< double v2_12;
< double v2_30;
< double v2_44;
< double v2_6;
< };
< Storage s(aotContext, argv);
< aotContext->setLocals(&s);
< {
< }
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(6);
< #endif
< while (!aotContext->loadAttachedLookup(23, aotContext->qmlScopeObject, &s.v2_4)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(6);
< #endif
< aotContext->initLoadAttachedLookup(23, QQmlPrivate::AOTCompiledContext::InvalidStringId, aotContext->qmlScopeObject);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<double *>(argv[0]) = double();
< }
< return;
< }
< }
< {
< }
< // generate_GetLookup
< {
< int retrieved;
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(8);
< #endif
< while (!aotContext->getObjectLookup(24, s.v2_4, &retrieved)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(8);
< #endif
< aotContext->initGetObjectLookup(24, s.v2_4);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<double *>(argv[0]) = double();
< }
< return;
< }
< }
< s.v2_6 = double(std::move(retrieved));
< }
< {
< }
< // generate_StoreReg
< {
< }
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(12);
< #endif
< while (!aotContext->loadScopeObjectPropertyLookup(25, &s.v2_10)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(12);
< #endif
< aotContext->initLoadScopeObjectPropertyLookup(25);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<double *>(argv[0]) = double();
< }
< return;
< }
< }
< {
< }
< // generate_Div
< QT_WARNING_PUSH
< QT_WARNING_DISABLE_MSVC(4723) // potential divide by 0
< s.v2_12 = (s.v2_6 / s.v2_10);
< QT_WARNING_POP
< {
< }
< // generate_StoreReg
< {
< }
< // generate_LoadQmlContextPropertyLookup
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(18);
< #endif
< while (!aotContext->loadSingletonLookup(26, &s.v2_16)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(18);
< #endif
< aotContext->initLoadSingletonLookup(26, QQmlPrivate::AOTCompiledContext::InvalidStringId);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<double *>(argv[0]) = double();
< }
< return;
< }
< }
< {
< }
< // generate_GetLookup
< {
< QVariant retrieved;
< #ifndef QT_NO_DEBUG
< aotContext->setInstructionPointer(20);
< #endif
< while (!aotContext->getObjectLookup(27, s.v2_16, &retrieved)) {
< #ifdef QT_NO_DEBUG
< aotContext->setInstructionPointer(20);
< #endif
< aotContext->initGetObjectLookupAsVariant(27, s.v2_16);
< if (aotContext->engine->hasError()) {
< aotContext->setReturnValueUndefined();
< if (argv[0]) {
<     *static_cast<double *>(argv[0]) = double();
< }
< return;
< }
< }
< s.v2_18 = aotContext->engine->fromVariant<bool>(std::move(retrieved));
< }
< {
< }
< // generate_JumpFalse
< if (!s.v2_18) {
<     goto label_0;
< }
< {
< }
< // generate_LoadReg
< {
< }
< {
< }
< // generate_Ret
< if (argv[0]) {
<     *static_cast<double *>(argv[0]) = s.v2_12;
< }
< return;
< label_0:;
< // generate_LoadInt
< s.v2_30 = double(3);
< {
< }
< // generate_StoreReg
< {
< }
< {
< }
< {
< }
< // generate_MoveReg
< {
< }
< // generate_MoveReg
< {
< }
< // generate_CallPropertyLookup
< {
< const double arg1 = s.v2_12;
< const double arg2 = s.v2_30;
< s.v2_44 = [&]() { 
< auto  tmpMin = (qIsNull(arg2) && qIsNull(arg1) && std::copysign(1.0, arg2) == -1) ? arg2 : ((arg2 < arg1 || std::isnan(arg2)) ? arg2 : arg1);
< return tmpMin;
< }();
< }
< {
< }
< // generate_Ret
< if (argv[0]) {
<     *static_cast<double *>(argv[0]) = s.v2_44;
< }
< return;
< }
```
