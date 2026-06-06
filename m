From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tokenspeed-{mla,triton}: init
Date: Sat, 06 Jun 2026 12:48:54 +0000
Message-ID: <527879.c4638628455@nixpkgs.nixlore.dev>
In-Reply-To: <527879@nixpkgs.nixlore.dev>
References: <527879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527879#issuecomment-4638628455
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `x86_64-darwin`, but it's about to get deprecated, so not worth bothering.
```
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.      Program arguments: /nix/store/wdjk9g74gr5rprmdvx9g5s84c9sbn4n0-clang-21.1.8/bin/clang++ @/nix/var/nix/builds/nix-13930-606043709/cc-params.auBjpQ
1.      /nix/var/nix/builds/nix-13930-606043709/source/llvm/build/tools/mlir/include/mlir/IR/BuiltinDialectBytecode.cpp.inc:4:86: current parser token ')'
2.      /nix/var/nix/builds/nix-13930-606043709/source/mlir/lib/IR/BuiltinDialectBytecode.cpp:28:1: parsing namespace '(anonymous)'
3.      /nix/var/nix/builds/nix-13930-606043709/source/llvm/build/tools/mlir/include/mlir/IR/BuiltinDialectBytecode.cpp.inc:1:93: parsing function body '(anonymous namespace)::readArrayAttr'
4.      /nix/var/nix/builds/nix-13930-606043709/source/llvm/build/tools/mlir/include/mlir/IR/BuiltinDialectBytecode.cpp.inc:1:93: in compound statement ('{}')
5.      /nix/var/nix/builds/nix-13930-606043709/source/llvm/build/tools/mlir/include/mlir/IR/BuiltinDialectBytecode.cpp.inc:3:48: in compound statement ('{}')
6.      /nix/var/nix/builds/nix-13930-606043709/source/mlir/include/mlir/Bytecode/BytecodeImplementation.h:472:6: instantiating function definition 'mlir::getChecked<mlir::ArrayAttr, llvm::SmallVector<mlir::Attribute> &>'
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.dylib            0x00000001222f5456 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 54
1  libLLVM.dylib            0x00000001222f2e2a llvm::sys::RunSignalHandlers() + 314
2  libLLVM.dylib            0x00000001222f496b llvm::sys::CleanupOnSignal(unsigned long) + 267
3  libLLVM.dylib            0x0000000122219aaf CrashRecoverySignalHandler(int) + 143
4  libsystem_platform.dylib 0x00007ff80b32037d _sigtramp + 29
5  (error)                  0x00007fb98602e7a0
6  libclang-cpp.dylib       0x00000001109340f8 (anonymous namespace)::CompareOverloadCandidatesForDisplay::CompareConversions(clang::OverloadCandidate const&, clang::OverloadCandidate const&) + 72
7  libclang-cpp.dylib       0x00000001109331b2 (anonymous namespace)::CompareOverloadCandidatesForDisplay::operator()(clang::OverloadCandidate const*, clang::OverloadCandidate const*) + 482
8  libclang-cpp.dylib       0x0000000110932c83 void std::__1::__stable_sort<std::__1::_ClassicAlgPolicy, (anonymous namespace)::CompareOverloadCandidatesForDisplay&, clang::OverloadCandidate**>(clang::OverloadCandidate**, clang::OverloadCandidate**, (anonymous namespace)::CompareOverloadCandidatesForDisplay&, std::__1::iterator_traits<clang::OverloadCandidate**>::difference_type, std::__1::iterator_traits<clang::OverloadCandidate**>::value_type*, long) + 83
9  libclang-cpp.dylib       0x00000001108ebcc5 clang::OverloadCandidateSet::CompleteCandidates(clang::Sema&, clang::OverloadCandidateDisplayKind, llvm::ArrayRef<clang::Expr*>, clang::SourceLocation, llvm::function_ref<bool (clang::OverloadCandidate&)>) + 2677
10 libclang-cpp.dylib       0x000000011090ab53 clang::OverloadCandidateSet::NoteCandidates(std::__1::pair<clang::SourceLocation, clang::PartialDiagnostic>, clang::Sema&, clang::OverloadCandidateDisplayKind, llvm::ArrayRef<clang::Expr*>, llvm::StringRef, clang::SourceLocation, llvm::function_ref<bool (clang::OverloadCandidate&)>) + 83
11 libclang-cpp.dylib       0x000000011091458d FinishOverloadedCallExpr(clang::Sema&, clang::Scope*, clang::Expr*, clang::UnresolvedLookupExpr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*, clang::OverloadCandidateSet*, clang::OverloadCandidate**, clang::OverloadingResult, bool) + 4829
12 libclang-cpp.dylib       0x0000000110913255 clang::Sema::BuildOverloadedCallExpr(clang::Scope*, clang::Expr*, clang::UnresolvedLookupExpr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*, bool, bool) + 1493
13 libclang-cpp.dylib       0x000000011057623e clang::Sema::BuildCallExpr(clang::Scope*, clang::Expr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*, bool, bool) + 1406
14 libclang-cpp.dylib       0x0000000110592e82 clang::Sema::ActOnCallExpr(clang::Scope*, clang::Expr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*) + 82
15 libclang-cpp.dylib       0x0000000110b08fa4 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformCallExpr(clang::CallExpr*) + 452
16 libclang-cpp.dylib       0x0000000110b1c1ab clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformDecltypeType(clang::TypeLocBuilder&, clang::DecltypeTypeLoc) + 59
17 libclang-cpp.dylib       0x0000000110af2830 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformType(clang::TypeSourceInfo*) + 192
18 libclang-cpp.dylib       0x0000000110af33c6 clang::Sema::SubstType(clang::QualType, clang::MultiLevelTemplateArgumentList const&, clang::SourceLocation, clang::DeclarationName, bool*) + 134
19 libclang-cpp.dylib       0x00000001109d57f8 clang::Sema::CheckTemplateIdType(clang::TemplateName, clang::SourceLocation, clang::TemplateArgumentListInfo&) + 1784
20 libclang-cpp.dylib       0x0000000110b18731 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformTemplateSpecializationType(clang::TypeLocBuilder&, clang::TemplateSpecializationTypeLoc, clang::TemplateName) + 2817
21 libclang-cpp.dylib       0x0000000110b21607 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformTemplateSpecializationType(clang::TypeLocBuilder&, clang::TemplateSpecializationTypeLoc) + 119
22 libclang-cpp.dylib       0x0000000110b1dfae clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformElaboratedType(clang::TypeLocBuilder&, clang::ElaboratedTypeLoc) + 238
23 libclang-cpp.dylib       0x0000000110af2830 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformType(clang::TypeSourceInfo*) + 192
24 libclang-cpp.dylib       0x0000000110afb7b4 (anonymous namespace)::TemplateInstantiator::TransformTemplateArgument(clang::TemplateArgumentLoc const&, clang::TemplateArgumentLoc&, bool) + 324
25 libclang-cpp.dylib       0x0000000110b17ef4 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformTemplateSpecializationType(clang::TypeLocBuilder&, clang::TemplateSpecializationTypeLoc, clang::TemplateName) + 708
26 libclang-cpp.dylib       0x0000000110b21607 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformTemplateSpecializationType(clang::TypeLocBuilder&, clang::TemplateSpecializationTypeLoc) + 119
27 libclang-cpp.dylib       0x0000000110b1dfae clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformElaboratedType(clang::TypeLocBuilder&, clang::ElaboratedTypeLoc) + 238
28 libclang-cpp.dylib       0x0000000110af2830 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformType(clang::TypeSourceInfo*) + 192
29 libclang-cpp.dylib       0x0000000110afb7b4 (anonymous namespace)::TemplateInstantiator::TransformTemplateArgument(clang::TemplateArgumentLoc const&, clang::TemplateArgumentLoc&, bool) + 324
30 libclang-cpp.dylib       0x0000000110afc184 bool clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformTemplateArguments<clang::TemplateArgumentLoc const*>(clang::TemplateArgumentLoc const*, clang::TemplateArgumentLoc const*, clang::TemplateArgumentListInfo&, bool) + 612
31 libclang-cpp.dylib       0x0000000110af5119 clang::Sema::SubstTemplateArguments(llvm::ArrayRef<clang::TemplateArgumentLoc>, clang::MultiLevelTemplateArgumentList const&, clang::TemplateArgumentListInfo&) + 89
32 libclang-cpp.dylib       0x0000000110aaf972 FinishTemplateArgumentDeduction(clang::Sema&, clang::NamedDecl*, clang::TemplateParameterList*, clang::TemplateDecl*, bool, llvm::ArrayRef<clang::TemplateArgumentLoc>, llvm::ArrayRef<clang::TemplateArgument>, llvm::SmallVectorImpl<clang::DeducedTemplateArgument>&, clang::sema::TemplateDeductionInfo&, bool) + 722
33 libclang-cpp.dylib       0x0000000110aaf67c void llvm::function_ref<void ()>::callback_fn<std::__1::enable_if<IsPartialSpecialization<clang::ClassTemplatePartialSpecializationDecl>::value, clang::TemplateDeductionResult>::type DeduceTemplateArguments<clang::ClassTemplatePartialSpecializationDecl>(clang::Sema&, clang::ClassTemplatePartialSpecializationDecl*, llvm::ArrayRef<clang::TemplateArgument>, clang::sema::TemplateDeductionInfo&)::'lambda'()>(long) + 140
34 libclang-cpp.dylib       0x000000010f45e50d clang::StackExhaustionHandler::runWithSufficientStackSpace(clang::SourceLocation, llvm::function_ref<void ()>) + 61
35 libclang-cpp.dylib       0x0000000110a663b2 clang::Sema::DeduceTemplateArguments(clang::ClassTemplatePartialSpecializationDecl*, llvm::ArrayRef<clang::TemplateArgument>, clang::sema::TemplateDeductionInfo&) + 978
36 libclang-cpp.dylib       0x0000000110af98da clang::Sema::InstantiateClassTemplateSpecialization(clang::SourceLocation, clang::ClassTemplateSpecializationDecl*, clang::TemplateSpecializationKind, bool, bool) + 922
37 libclang-cpp.dylib       0x0000000110bd1fb3 void llvm::function_ref<void ()>::callback_fn<clang::Sema::RequireCompleteTypeImpl(clang::SourceLocation, clang::QualType, clang::Sema::CompleteTypeKind, clang::Sema::TypeDiagnoser*)::$_0>(long) + 67
38 libclang-cpp.dylib       0x000000010f45e50d clang::StackExhaustionHandler::runWithSufficientStackSpace(clang::SourceLocation, llvm::function_ref<void ()>) + 61
39 libclang-cpp.dylib       0x0000000110bafc33 clang::Sema::RequireCompleteTypeImpl(clang::SourceLocation, clang::QualType, clang::Sema::CompleteTypeKind, clang::Sema::TypeDiagnoser*) + 2259
40 libclang-cpp.dylib       0x0000000110baf205 clang::Sema::RequireCompleteType(clang::SourceLocation, clang::QualType, clang::Sema::CompleteTypeKind, clang::Sema::TypeDiagnoser&) + 21
41 libclang-cpp.dylib       0x0000000110274aea clang::Sema::RequireCompleteDeclContext(clang::CXXScopeSpec&, clang::DeclContext*) + 218
42 libclang-cpp.dylib       0x0000000110a014b4 clang::Sema::CheckTypenameType(clang::ElaboratedTypeKeyword, clang::SourceLocation, clang::NestedNameSpecifierLoc, clang::IdentifierInfo const&, clang::SourceLocation, bool) + 164
43 libclang-cpp.dylib       0x0000000110b19a3c clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformDependentNameType(clang::TypeLocBuilder&, clang::DependentNameTypeLoc, bool) + 300
44 libclang-cpp.dylib       0x0000000110af2830 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformType(clang::TypeSourceInfo*) + 192
45 libclang-cpp.dylib       0x0000000110af33c6 clang::Sema::SubstType(clang::QualType, clang::MultiLevelTemplateArgumentList const&, clang::SourceLocation, clang::DeclarationName, bool*) + 134
46 libclang-cpp.dylib       0x00000001109d57f8 clang::Sema::CheckTemplateIdType(clang::TemplateName, clang::SourceLocation, clang::TemplateArgumentListInfo&) + 1784
47 libclang-cpp.dylib       0x0000000110b18731 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformTemplateSpecializationType(clang::TypeLocBuilder&, clang::TemplateSpecializationTypeLoc, clang::TemplateName) + 2817
48 libclang-cpp.dylib       0x0000000110b177d2 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformTSIInObjectScope(clang::TypeLoc, clang::QualType, clang::NamedDecl*, clang::CXXScopeSpec&) + 210
49 libclang-cpp.dylib       0x0000000110afe392 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformNestedNameSpecifierLoc(clang::NestedNameSpecifierLoc, clang::QualType, clang::NamedDecl*) + 738
50 libclang-cpp.dylib       0x0000000110b0e19a clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformDependentScopeDeclRefExpr(clang::DependentScopeDeclRefExpr*, bool, clang::TypeSourceInfo**) + 74
51 libclang-cpp.dylib       0x0000000110b2d86e clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformCondition(clang::SourceLocation, clang::VarDecl*, clang::Expr*, clang::Sema::ConditionKind) + 174
52 libclang-cpp.dylib       0x0000000110b2af3f clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformIfStmt(clang::IfStmt*) + 191
53 libclang-cpp.dylib       0x0000000110b0ed75 clang::TreeTransform<(anonymous namespace)::TemplateInstantiator>::TransformCompoundStmt(clang::CompoundStmt*, bool) + 949
54 libclang-cpp.dylib       0x0000000110afab76 clang::Sema::SubstStmt(clang::Stmt*, clang::MultiLevelTemplateArgumentList const&) + 86
55 libclang-cpp.dylib       0x0000000110b565b0 clang::Sema::InstantiateFunctionDefinition(clang::SourceLocation, clang::FunctionDecl*, bool, bool, bool) + 2992
56 libclang-cpp.dylib       0x000000010f45e50d clang::StackExhaustionHandler::runWithSufficientStackSpace(clang::SourceLocation, llvm::function_ref<void ()>) + 61
57 libclang-cpp.dylib       0x0000000110a703e8 clang::Sema::DeduceReturnType(clang::FunctionDecl*, clang::SourceLocation, bool) + 232
58 libclang-cpp.dylib       0x000000011056dc7e clang::Sema::DiagnoseUseOfDecl(clang::NamedDecl*, llvm::ArrayRef<clang::SourceLocation>, clang::ObjCInterfaceDecl const*, bool, bool, clang::ObjCInterfaceDecl*, bool) + 1198
59 libclang-cpp.dylib       0x0000000110913361 FinishOverloadedCallExpr(clang::Sema&, clang::Scope*, clang::Expr*, clang::UnresolvedLookupExpr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*, clang::OverloadCandidateSet*, clang::OverloadCandidate**, clang::OverloadingResult, bool) + 177
60 libclang-cpp.dylib       0x0000000110913255 clang::Sema::BuildOverloadedCallExpr(clang::Scope*, clang::Expr*, clang::UnresolvedLookupExpr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*, bool, bool) + 1493
61 libclang-cpp.dylib       0x000000011057623e clang::Sema::BuildCallExpr(clang::Scope*, clang::Expr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*, bool, bool) + 1406
62 libclang-cpp.dylib       0x0000000110592e82 clang::Sema::ActOnCallExpr(clang::Scope*, clang::Expr*, clang::SourceLocation, llvm::MutableArrayRef<clang::Expr*>, clang::SourceLocation, clang::Expr*) + 82
63 libclang-cpp.dylib       0x000000010f6468e1 clang::Parser::ParsePostfixExpressionSuffix(clang::ActionResult<clang::Expr*, true>) + 5361
64 libclang-cpp.dylib       0x000000010f648772 clang::Parser::ParseCastExpression(clang::CastParseKind, bool, bool&, clang::TypoCorrectionTypeBehavior, bool, bool*) + 2610
65 libclang-cpp.dylib       0x000000010f649b2a clang::Parser::ParseCastExpression(clang::CastParseKind, bool, bool&, clang::TypoCorrectionTypeBehavior, bool, bool*) + 7658
66 libclang-cpp.dylib       0x000000010f643946 clang::Parser::ParseAssignmentExpression(clang::TypoCorrectionTypeBehavior) + 310
67 libclang-cpp.dylib       0x000000010f6437ee clang::Parser::ParseExpression(clang::TypoCorrectionTypeBehavior) + 14
68 libclang-cpp.dylib       0x000000010f6c5a91 clang::Parser::ParseReturnStatement() + 289
69 libclang-cpp.dylib       0x000000010f6be856 clang::Parser::ParseStatementOrDeclarationAfterAttributes(llvm::SmallVector<clang::Stmt*, 24u>&, clang::Parser::ParsedStmtContext, clang::SourceLocation*, clang::ParsedAttributes&, clang::ParsedAttributes&) + 4310
70 libclang-cpp.dylib       0x000000010f6bd50d clang::Parser::ParseStatementOrDeclaration(llvm::SmallVector<clang::Stmt*, 24u>&, clang::Parser::ParsedStmtContext, clang::SourceLocation*) + 365
71 libclang-cpp.dylib       0x000000010f6c838f clang::Parser::ParseCompoundStatementBody(bool) + 2479
72 libclang-cpp.dylib       0x000000010f6ca6b8 void llvm::function_ref<void ()>::callback_fn<clang::Parser::ParseCompoundStatement(bool, unsigned int)::$_0>(long) + 24
73 libclang-cpp.dylib       0x000000010f45e50d clang::StackExhaustionHandler::runWithSufficientStackSpace(clang::SourceLocation, llvm::function_ref<void ()>) + 61
74 libclang-cpp.dylib       0x000000010f6bec99 clang::Parser::ParseStatementOrDeclarationAfterAttributes(llvm::SmallVector<clang::Stmt*, 24u>&, clang::Parser::ParsedStmtContext, clang::SourceLocation*, clang::ParsedAttributes&, clang::ParsedAttributes&) + 5401
75 libclang-cpp.dylib       0x000000010f6bd50d clang::Parser::ParseStatementOrDeclaration(llvm::SmallVector<clang::Stmt*, 24u>&, clang::Parser::ParsedStmtContext, clang::SourceLocation*) + 365
76 libclang-cpp.dylib       0x000000010f6c20a0 clang::Parser::ParseIfStatement(clang::SourceLocation*) + 1280
77 libclang-cpp.dylib       0x000000010f6be910 clang::Parser::ParseStatementOrDeclarationAfterAttributes(llvm::SmallVector<clang::Stmt*, 24u>&, clang::Parser::ParsedStmtContext, clang::SourceLocation*, clang::ParsedAttributes&, clang::ParsedAttributes&) + 4496
78 libclang-cpp.dylib       0x000000010f6bd50d clang::Parser::ParseStatementOrDeclaration(llvm::SmallVector<clang::Stmt*, 24u>&, clang::Parser::ParsedStmtContext, clang::SourceLocation*) + 365
79 libclang-cpp.dylib       0x000000010f6c838f clang::Parser::ParseCompoundStatementBody(bool) + 2479
80 libclang-cpp.dylib       0x000000010f6c8e5a clang::Parser::ParseFunctionStatementBody(clang::Decl*, clang::Parser::ParseScope&) + 186
81 libclang-cpp.dylib       0x000000010f6e6be0 clang::Parser::ParseFunctionDefinition(clang::ParsingDeclarator&, clang::Parser::ParsedTemplateInfo const&, clang::Parser::LateParsedAttrList*) + 4384
82 libclang-cpp.dylib       0x000000010f605224 clang::Parser::ParseDeclGroup(clang::ParsingDeclSpec&, clang::DeclaratorContext, clang::ParsedAttributes&, clang::Parser::ParsedTemplateInfo&, clang::SourceLocation*, clang::Parser::ForRangeInit*) + 5988
83 libclang-cpp.dylib       0x000000010f6e583a clang::Parser::ParseDeclOrFunctionDefInternal(clang::ParsedAttributes&, clang::ParsedAttributes&, clang::ParsingDeclSpec&, clang::AccessSpecifier) + 1162
84 libclang-cpp.dylib       0x000000010f6e517f clang::Parser::ParseDeclarationOrFunctionDefinition(clang::ParsedAttributes&, clang::ParsedAttributes&, clang::ParsingDeclSpec*, clang::AccessSpecifier) + 607
85 libclang-cpp.dylib       0x000000010f6e3940 clang::Parser::ParseExternalDeclaration(clang::ParsedAttributes&, clang::ParsedAttributes&, clang::ParsingDeclSpec*) + 2240
86 libclang-cpp.dylib       0x000000010f627b00 clang::Parser::ParseInnerNamespace(llvm::SmallVector<clang::Parser::InnerNamespaceInfo, 4u> const&, unsigned int, clang::SourceLocation&, clang::ParsedAttributes&, clang::BalancedDelimiterTracker&) + 288
87 libclang-cpp.dylib       0x000000010f627352 clang::Parser::ParseNamespace(clang::DeclaratorContext, clang::SourceLocation&, clang::SourceLocation) + 6178
88 libclang-cpp.dylib       0x000000010f602de2 clang::Parser::ParseDeclaration(clang::DeclaratorContext, clang::SourceLocation&, clang::ParsedAttributes&, clang::ParsedAttributes&, clang::SourceLocation*) + 898
89 libclang-cpp.dylib       0x000000010f6e314b clang::Parser::ParseExternalDeclaration(clang::ParsedAttributes&, clang::ParsedAttributes&, clang::ParsingDeclSpec*) + 203
90 libclang-cpp.dylib       0x000000010f6e1bf4 clang::Parser::ParseTopLevelDecl(clang::OpaquePtr<clang::DeclGroupRef>&, clang::Sema::ModuleImportState&) + 1380
91 libclang-cpp.dylib       0x000000010f5eb43e clang::ParseAST(clang::Sema&, bool, bool) + 798
92 libclang-cpp.dylib       0x0000000111771d2f clang::FrontendAction::Execute() + 47
93 libclang-cpp.dylib       0x00000001116e8364 clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 964
94 libclang-cpp.dylib       0x000000011180389a clang::ExecuteCompilerInvocation(clang::CompilerInstance*) + 490
95 clang++                  0x0000000102b49e8c cc1_main(llvm::ArrayRef<char const*>, char const*, void*) + 4924
96 clang++                  0x0000000102b46be3 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>&, llvm::ToolContext const&) + 403
97 libclang-cpp.dylib       0x000000011133fe5e void llvm::function_ref<void ()>::callback_fn<clang::driver::CC1Command::Execute(llvm::ArrayRef<std::__1::optional<llvm::StringRef>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, bool*) const::$_0>(long) + 30
98 libLLVM.dylib            0x00000001222197e8 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 120
99 libclang-cpp.dylib       0x000000011133f4ea clang::driver::CC1Command::Execute(llvm::ArrayRef<std::__1::optional<llvm::StringRef>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, bool*) const + 394
100 libclang-cpp.dylib       0x00000001112f9439 clang::driver::Compilation::ExecuteCommand(clang::driver::Command const&, clang::driver::Command const*&, bool) const + 601
101 libclang-cpp.dylib       0x00000001112f964f clang::driver::Compilation::ExecuteJobs(clang::driver::JobList const&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*>>&, bool) const + 159
102 libclang-cpp.dylib       0x000000011131c913 clang::driver::Driver::ExecuteCompilation(clang::driver::Compilation&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*>>&) + 403
103 clang++                  0x0000000102b46062 clang_main(int, char**, llvm::ToolContext const&) + 5810
104 clang++                  0x0000000102b54930 main + 128
105 (error)                  0x0000000202c40781
clang++: error: clang frontend command failed with exit code 139 (use -v to see invocation)
clang version 21.1.8
Target: x86_64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/wdjk9g74gr5rprmdvx9g5s84c9sbn4n0-clang-21.1.8/bin
clang++: note: diagnostic msg:
********************

PLEASE ATTACH THE FOLLOWING FILES TO THE BUG REPORT:
Preprocessed source(s) and associated run script(s) are located at:
clang++: note: diagnostic msg: /nix/var/nix/builds/nix-13930-606043709/BuiltinDialectBytecode-f0b820.cpp
clang++: note: diagnostic msg: /nix/var/nix/builds/nix-13930-606043709/BuiltinDialectBytecode-f0b820.sh
clang++: note: diagnostic msg: Crash backtrace is located in
clang++: note: diagnostic msg: /homeless-shelter/Library/Logs/DiagnosticReports/clang++_<YYYY-MM-DD-HHMMSS>_<hostname>.crash
clang++: note: diagnostic msg: (choose the .crash file that corresponds to your crash)
clang++: note: diagnostic msg:

********************
make[2]: *** [tools/mlir/lib/IR/CMakeFiles/obj.MLIRIR.dir/build.make:241: tools/mlir/lib/IR/CMakeFiles/obj.MLIRIR.dir/BuiltinDialectBytecode.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```
